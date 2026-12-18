import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';
import 'package:waitsafe_server/src/domain/deadline_checker.dart';
import 'package:waitsafe_server/src/generated/protocol.dart';
import 'package:waitsafe_server/src/services/email_alert_service.dart';

import 'test_tools/serverpod_test_tools.dart';

class _FakeSender implements EmailSender {
  final List<EmailMessage> sent = [];

  @override
  Future<bool> send(EmailMessage message) async {
    sent.add(message);
    return true;
  }
}

void main() {
  withServerpod('F4 StatusEndpoint & F5 Demo Mode', (
    sessionBuilder,
    endpoints,
  ) {
    final ownerSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'f4-owner',
        {},
      ),
    );
    final strangerSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'f4-stranger',
        {},
      ),
    );

    test('unauthorized user cannot view another user journey status', () async {
      final contact = await endpoints.contact.add(
        ownerSession,
        'Alice',
        'alice@example.com',
      );
      final journey = await endpoints.journey.create(
        ownerSession,
        'Home',
        DateTime.now().toUtc().add(const Duration(hours: 1)),
        300,
        60,
        [contact.id!],
        demoMode: false,
      );

      final ownerSnapshot = await endpoints.status.getSnapshot(
        ownerSession,
        journey.id!,
      );
      expect(ownerSnapshot.id, journey.id);

      await expectLater(
        () => endpoints.status.getSnapshot(strangerSession, journey.id!),
        throwsException,
      );
    });

    test('demo mode uses compressed timings and labels alert email [DEMO]',
        () async {
      final session = sessionBuilder.build();
      final contact = await endpoints.contact.add(
        ownerSession,
        'Demo Contact',
        'demo@example.com',
      );
      final now = DateTime.now().toUtc();
      final created = await endpoints.journey.create(
        ownerSession,
        'Demo Park',
        now.add(const Duration(minutes: 10)),
        20,
        10,
        [contact.id!],
        demoMode: true,
      );
      expect(created.demoMode, isTrue);
      expect(created.checkInIntervalSeconds, 20);
      expect(created.gracePeriodSeconds, 10);

      final started = await endpoints.journey.start(ownerSession, created.id!);
      final fake = _FakeSender();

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
      expect(fake.sent.first.subject, startsWith('[DEMO] '));
      expect(fake.sent.first.textBody, contains('DEMO MODE ALERT'));
    });
  });
}
