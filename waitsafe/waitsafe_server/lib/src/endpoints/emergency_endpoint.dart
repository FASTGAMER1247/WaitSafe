import 'package:serverpod/serverpod.dart';

import '../auth/auth_helper.dart';
import '../domain/deadline_checker.dart';
import '../domain/journey_state_machine.dart';
import '../generated/protocol.dart';
import '../services/email_alert_service.dart';
import 'location_endpoint.dart';

/// Manual emergency share endpoint (F3).
class EmergencyEndpoint extends Endpoint {
  /// Triggers an immediate `manual` emergency alert.
  ///
  /// - If the user has an active journey, alerts that journey's selected
  ///   trusted contacts and records an idempotent [AlertEvent] (rate-limited
  ///   to 30-second buckets to avoid double-tap spam).
  /// - Otherwise, alerts all of the user's saved trusted contacts.
  Future<bool> trigger(
    Session session, {
    double? lat,
    double? lng,
    double? accuracyMeters,
  }) async {
    return await triggerWithSender(
      session,
      lat: lat,
      lng: lng,
      accuracyMeters: accuracyMeters,
    );
  }

  /// Internal helper allowing tests to inject a deterministic [EmailSender].
  static Future<bool> triggerWithSender(
    Session session, {
    double? lat,
    double? lng,
    double? accuracyMeters,
    EmailSender? sender,
  }) async {
    final user = await AuthHelper.requireUser(session);
    final now = DateTime.now().toUtc();

    if (lat != null && lng != null) {
      LocationEndpoint.validateCoordinates(
        lat,
        lng,
        accuracyMeters: accuracyMeters,
      );
    }

    final activeJourney = await Journey.db.findFirstRow(
      session,
      where: (j) =>
          j.userId.equals(user.id!) &
          j.state.inSet(JourneyStateMachine.nonTerminalStates.toSet()),
    );

    if (activeJourney != null) {
      if (lat != null && lng != null) {
        await LocationPing.db.insertRow(
          session,
          LocationPing(
            journeyId: activeJourney.id!,
            lat: lat,
            lng: lng,
            accuracyMeters: accuracyMeters,
            recordedAt: now,
          ),
        );
      }

      // 30-second rate-limit bucket prevents accidental double-tap spam.
      final bucket = (now.millisecondsSinceEpoch ~/ 30000).toString();
      final alert = await DeadlineChecker.recordAlertEventIdempotent(
        session,
        journeyId: activeJourney.id!,
        type: 'manual',
        deadlineKey: 'manual-$bucket',
        sentAt: now,
      );
      if (alert == null) {
        // Already triggered within this 30s window.
        return true;
      }
      return await AlertDeliveryService.deliverAlertEvent(
        session,
        alert,
        sender: sender,
      );
    }

    // No active journey: fall back to all saved trusted contacts.
    final contacts = await TrustedContact.db.find(
      session,
      where: (c) => c.userId.equals(user.id!),
    );
    if (contacts.isEmpty) {
      throw StateError('No trusted contacts configured.');
    }

    final emailSender = sender ?? ResendEmailSender.fromSession(session);
    final userName = user.name.trim().isNotEmpty ? user.name.trim() : 'WaitSafe User';
    var allSucceeded = true;
    for (final contact in contacts) {
      final msg = AlertMessageFormatter.build(
        toEmail: contact.email,
        userName: userName,
        alertType: 'manual',
        destination: 'No active journey',
        timestampUtc: now,
        journeyId: 0,
        lat: lat,
        lng: lng,
      );
      final ok = await emailSender.send(msg);
      if (!ok) allSucceeded = false;
    }
    return allSucceeded;
  }
}
