import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';
import 'package:waitsafe_server/src/endpoints/emergency_endpoint.dart';
import 'package:waitsafe_server/src/generated/protocol.dart';
import 'package:waitsafe_server/src/services/email_alert_service.dart';

import 'test_tools/serverpod_test_tools.dart';

class _FakeEmailSender implements EmailSender {
  final List<EmailMessage> sent = [];

  @override
  Future<bool> send(EmailMessage message) async {
    sent.add(message);
    return true;
  }
}

void main() {
  withServerpod('LocationEndpoint & EmergencyEndpoint', (
    sessionBuilder,
    endpoints,
  ) {
    final userASession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'emg-user-a',
        {},
      ),
    );
    final userBSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'emg-user-b',
        {},
      ),
    );

    test('rejects unauthenticated access', () async {
      await expectLater(
        () => endpoints.location.ping(sessionBuilder, 28.6, 77.2),
        throwsException,
      );
      await expectLater(
        () => endpoints.emergency.trigger(sessionBuilder),
        throwsException,
      );
    });

    test('validates coordinate bounds and stores ping', () async {
      final contact = await endpoints.contact.add(
        userASession,
        'Alice',
        'alice@example.com',
      );
      final journey = await endpoints.journey.create(
        userASession,
        'Home',
        DateTime.now().toUtc().add(const Duration(hours: 1)),
        300,
        60,
        [contact.id!],
        demoMode: false,
      );
      await endpoints.journey.start(userASession, journey.id!);

      await expectLater(
        () => endpoints.location.ping(userASession, 95, 77.2),
        throwsArgumentError,
      );
      await expectLater(
        () => endpoints.location.ping(userASession, 28.6, -200),
        throwsArgumentError,
      );
      await expectLater(
        () => endpoints.location.ping(
          userASession,
          28.6,
          77.2,
          accuracyMeters: -5,
        ),
        throwsArgumentError,
      );

      final ping = await endpoints.location.ping(
        userASession,
        28.6139,
        77.2090,
        accuracyMeters: 12.5,
      );
      expect(ping.journeyId, journey.id);
      expect(ping.lat, 28.6139);
      expect(ping.lng, 77.2090);
    });

    test('cross-user ping isolation', () async {
      final bContact = await endpoints.contact.add(
        userBSession,
        'Bob',
        'bob@example.com',
      );
      final bJourney = await endpoints.journey.create(
        userBSession,
        'Station',
        DateTime.now().toUtc().add(const Duration(hours: 1)),
        300,
        60,
        [bContact.id!],
        demoMode: false,
      );

      await expectLater(
        () => endpoints.location.ping(
          userASession,
          28.6,
          77.2,
          journeyId: bJourney.id,
        ),
        throwsException,
      );
    });

    test('emergency with active journey notifies journey contact with location and rate-limits',
        () async {
      final c1 = await endpoints.contact.add(
        userASession,
        'Selected',
        'selected@example.com',
      );
      await endpoints.contact.add(
        userASession,
        'NotSelected',
        'other@example.com',
      );
      final journey = await endpoints.journey.create(
        userASession,
        'Airport',
        DateTime.now().toUtc().add(const Duration(hours: 1)),
        300,
        60,
        [c1.id!],
        demoMode: false,
      );
      await endpoints.journey.start(userASession, journey.id!);
      await endpoints.location.ping(userASession, 28.5562, 77.1000);

      final fake = _FakeEmailSender();
      final session = userASession.build();

      final ok1 = await EmergencyEndpoint.triggerWithSender(
        session,
        sender: fake,
      );
      expect(ok1, isTrue);
      expect(fake.sent.length, 1);
      expect(fake.sent.first.to, 'selected@example.com');
      expect(fake.sent.first.textBody, contains('28.5562, 77.1'));
      expect(fake.sent.first.textBody, contains('Emergency Share'));

      // Duplicate tap within 30s bucket is rate-limited (no second email).
      final ok2 = await EmergencyEndpoint.triggerWithSender(
        session,
        sender: fake,
      );
      expect(ok2, isTrue);
      expect(fake.sent.length, 1);
    });

    test('emergency without active journey falls back to all saved contacts',
        () async {
      await endpoints.contact.add(userASession, 'One', 'one@example.com');
      await endpoints.contact.add(userASession, 'Two', 'two@example.com');

      final fake = _FakeEmailSender();
      final session = userASession.build();

      final ok = await EmergencyEndpoint.triggerWithSender(
        session,
        sender: fake,
      );
      expect(ok, isTrue);
      expect(fake.sent.length, 2);
      expect(
        fake.sent.map((m) => m.to).toSet(),
        {'one@example.com', 'two@example.com'},
      );
    });
  });
}
