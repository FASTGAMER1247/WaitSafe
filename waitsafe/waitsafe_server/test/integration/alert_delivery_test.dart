import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';
import 'package:waitsafe_server/src/domain/deadline_checker.dart';
import 'package:waitsafe_server/src/generated/protocol.dart';
import 'package:waitsafe_server/src/services/email_alert_service.dart';

import 'test_tools/serverpod_test_tools.dart';

class FakeEmailSender implements EmailSender {
  final List<EmailMessage> sent = [];
  bool shouldSucceed = true;

  @override
  Future<bool> send(EmailMessage message) async {
    sent.add(message);
    return shouldSucceed;
  }
}

void main() {
  group('AlertMessageFormatter', () {
    test('includes required alert fields and map link', () {
      final ts = DateTime.utc(2026, 12, 19, 10, 30);
      final msg = AlertMessageFormatter.build(
        toEmail: 'alice@example.com',
        userName: 'Sam',
        alertType: 'missed_checkin',
        destination: 'Central Station',
        timestampUtc: ts,
        journeyId: 42,
        lat: 28.6139,
        lng: 77.2090,
      );

      expect(msg.to, 'alice@example.com');
      expect(msg.subject, contains('Missed Check-In'));
      expect(msg.subject, contains('Sam'));
      expect(msg.textBody, contains('Traveller: Sam'));
      expect(msg.textBody, contains('Destination: Central Station'));
      expect(msg.textBody, contains('2026-12-19T10:30:00.000Z'));
      expect(msg.textBody, contains('https://maps.google.com/?q=28.6139,77.209'));
      expect(msg.textBody, contains('/status/42'));
    });

    test('formats marked_safe resolution email', () {
      final msg = AlertMessageFormatter.build(
        toEmail: 'alice@example.com',
        userName: 'Sam',
        alertType: 'marked_safe',
        destination: 'Home',
        timestampUtc: DateTime.utc(2026, 12, 19, 11, 0),
        journeyId: 7,
      );

      expect(msg.subject, contains('marked safe'));
      expect(msg.textBody, contains('confirmed they are safe'));
    });
  });

  withServerpod('AlertDeliveryService', (sessionBuilder, endpoints) {
    final userSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'alert-user-a',
        {},
      ),
    );

    test('delivers once and skips duplicate send when status is sent', () async {
      final session = sessionBuilder.build();
      final contact = await endpoints.contact.add(
        userSession,
        'Alice',
        'alice@example.com',
      );
      final now = DateTime.now().toUtc();
      final created = await endpoints.journey.create(
        userSession,
        'Airport',
        now.add(const Duration(hours: 1)),
        300,
        60,
        [contact.id!],
        demoMode: false,
      );
      final started = await endpoints.journey.start(userSession, created.id!);

      final fake = FakeEmailSender();
      final deadline = started.nextDeadlineAt!.toUtc();
      await DeadlineChecker.processJourney(
        session,
        started.id!,
        nowOverride: deadline.add(const Duration(seconds: 1)),
        emailSender: fake,
      );
      final graceExpiry = (await Journey.db.findById(session, started.id!))!
          .nextDeadlineAt!
          .toUtc();
      await DeadlineChecker.processJourney(
        session,
        started.id!,
        nowOverride: graceExpiry.add(const Duration(seconds: 1)),
        emailSender: fake,
      );

      expect(fake.sent.length, 1);
      final alerts = await AlertEvent.db.find(
        session,
        where: (a) => a.journeyId.equals(started.id!),
      );
      expect(alerts.length, 1);
      expect(alerts.first.status, 'sent');

      // Calling deliverAlertEvent again does not send a second email.
      await AlertDeliveryService.deliverAlertEvent(
        session,
        alerts.first,
        sender: fake,
      );
      expect(fake.sent.length, 1);
    });
  });
}
