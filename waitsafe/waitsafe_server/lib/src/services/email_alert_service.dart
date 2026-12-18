import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Outgoing email payload (no secrets stored here).
class EmailMessage {
  const EmailMessage({
    required this.to,
    required this.subject,
    required this.textBody,
  });

  final String to;
  final String subject;
  final String textBody;
}

/// Pluggable email transport interface so tests can use a deterministic fake.
abstract class EmailSender {
  Future<bool> send(EmailMessage message);
}

/// Sends transactional emails via the Resend HTTPS API using `dart:io`.
/// Falls back to a safe dev log when `apiKey` is unset locally.
class ResendEmailSender implements EmailSender {
  ResendEmailSender({
    required this.apiKey,
    this.fromAddress = 'WaitSafe <onboarding@resend.dev>',
    this.timeout = const Duration(seconds: 10),
    this.session,
  });

  factory ResendEmailSender.fromSession(Session session) {
    final apiKey = session.serverpod.getPassword('resendApiKey');
    return ResendEmailSender(apiKey: apiKey, session: session);
  }

  final String? apiKey;
  final String fromAddress;
  final Duration timeout;
  final Session? session;

  @override
  Future<bool> send(EmailMessage message) async {
    final key = apiKey?.trim();
    if (key == null || key.isEmpty) {
      session?.log(
        '[EmailAlert] resendApiKey not set; skipping real send (dev fallback).',
      );
      return true;
    }

    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request = await client
          .postUrl(Uri.parse('https://api.resend.com/emails'))
          .timeout(timeout);
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $key');
      request.headers.contentType = ContentType.json;
      request.write(
        jsonEncode({
          'from': fromAddress,
          'to': [message.to],
          'subject': message.subject,
          'text': message.textBody,
        }),
      );
      final response = await request.close().timeout(timeout);
      // Drain body without logging it to avoid leaking content.
      await response.drain<void>();
      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (e) {
      session?.log(
        '[EmailAlert] HTTPS send failed (${e.runtimeType}).',
        level: LogLevel.warning,
      );
      return false;
    } finally {
      client.close(force: true);
    }
  }
}

/// Formats alert and "marked safe" emails per KNOWLEDGE_BASE.md section 6.
class AlertMessageFormatter {
  static const String baseStatusUrl = 'https://waitsafe.serverpod.space/status';

  static String formatAlertType(String type) {
    switch (type) {
      case 'missed_checkin':
        return 'Missed Check-In';
      case 'eta_overdue':
        return 'ETA Overdue';
      case 'manual':
        return 'Emergency Share';
      case 'marked_safe':
        return 'Marked Safe';
      default:
        return type;
    }
  }

  static EmailMessage build({
    required String toEmail,
    required String userName,
    required String alertType,
    required String destination,
    required DateTime timestampUtc,
    required int journeyId,
    double? lat,
    double? lng,
    bool demoMode = false,
  }) {
    final utc = timestampUtc.toUtc();
    final label = formatAlertType(alertType);
    final demoPrefix = demoMode ? '[DEMO] ' : '';
    final subject = alertType == 'marked_safe'
        ? '$demoPrefix[WaitSafe] $userName marked safe ($destination)'
        : '$demoPrefix[WaitSafe Alert] $label — $userName';

    final buffer = StringBuffer();
    if (demoMode) {
      buffer.writeln('*** DEMO MODE ALERT — compressed timings, not a real emergency ***');
    }
    buffer
      ..writeln('WaitSafe Notification: $label')
      ..writeln('Traveller: $userName')
      ..writeln('Destination: $destination')
      ..writeln('Timestamp (UTC): ${utc.toIso8601String()}')
      ..writeln('Status link: $baseStatusUrl/$journeyId');

    if (lat != null && lng != null) {
      buffer
        ..writeln('Last known coordinates: $lat, $lng')
        ..writeln('Map link: https://maps.google.com/?q=$lat,$lng');
    } else {
      buffer.writeln('Last known coordinates: unavailable');
    }

    buffer
      ..writeln()
      ..writeln(
        alertType == 'marked_safe'
            ? '$userName has confirmed they are safe. This resolves the previous alert.'
            : 'Contacts are being alerted because a check-in or ETA was missed. WaitSafe supplements emergency services and does not replace them.',
      );

    return EmailMessage(
      to: toEmail,
      subject: subject,
      textBody: buffer.toString(),
    );
  }
}

/// Orchestrates idempotent delivery of [AlertEvent] notifications.
class AlertDeliveryService {
  /// Sends notifications for [alertEvent] to all journey contacts and updates
  /// [AlertEvent.status] to `'sent'` or `'failed'`.
  ///
  /// Skips sending if [alertEvent.status] is already `'sent'`.
  static Future<bool> deliverAlertEvent(
    Session session,
    AlertEvent alertEvent, {
    EmailSender? sender,
  }) async {
    if (alertEvent.status == 'sent') {
      return true;
    }

    final journey = await Journey.db.findById(session, alertEvent.journeyId);
    if (journey == null) return false;

    final user = await User.db.findById(session, journey.userId);
    final userName = (user?.name.trim().isNotEmpty ?? false)
        ? user!.name.trim()
        : 'WaitSafe User';

    final links = await JourneyContact.db.find(
      session,
      where: (jc) => jc.journeyId.equals(journey.id!),
    );
    if (links.isEmpty) {
      alertEvent.status = 'failed';
      await AlertEvent.db.updateRow(session, alertEvent);
      return false;
    }

    final contactIds = links.map((l) => l.contactId).toSet();
    final contacts = await TrustedContact.db.find(
      session,
      where: (c) => c.id.inSet(contactIds),
    );

    final emailSender = sender ?? ResendEmailSender.fromSession(session);
    var allSucceeded = contacts.isNotEmpty;
    for (final contact in contacts) {
      final msg = AlertMessageFormatter.build(
        toEmail: contact.email,
        userName: userName,
        alertType: alertEvent.type,
        destination: journey.destination,
        timestampUtc: alertEvent.sentAt,
        journeyId: journey.id!,
        lat: alertEvent.lat,
        lng: alertEvent.lng,
        demoMode: journey.demoMode,
      );
      final ok = await emailSender.send(msg);
      if (!ok) allSucceeded = false;
    }

    alertEvent.status = allSucceeded ? 'sent' : 'failed';
    await AlertEvent.db.updateRow(session, alertEvent);
    return allSucceeded;
  }
}
