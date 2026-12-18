import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';
import 'package:waitsafe_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('JourneyEndpoint', (sessionBuilder, endpoints) {
    final userASession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'journey-user-a',
        {},
      ),
    );
    final userBSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'journey-user-b',
        {},
      ),
    );

    test('create, start, arrive lifecycle and one-active-journey rule',
        () async {
      final contact = await endpoints.contact.add(
        userASession,
        'Alice',
        'alice@example.com',
      );
      final eta = DateTime.now().toUtc().add(const Duration(minutes: 30));

      final created = await endpoints.journey.create(
        userASession,
        'Home',
        eta,
        300,
        60,
        [contact.id!],
        demoMode: false,
      );
      expect(created.state, JourneyState.PLANNED);

      // Second active/planned journey is rejected.
      await expectLater(
        () => endpoints.journey.create(
          userASession,
          'Work',
          eta,
          300,
          60,
          [contact.id!],
          demoMode: false,
        ),
        throwsStateError,
      );

      final started = await endpoints.journey.start(userASession, created.id!);
      expect(started.state, JourneyState.ACTIVE);
      expect(started.nextDeadlineAt, isNotNull);

      final arrived = await endpoints.journey.arrive(userASession, created.id!);
      expect(arrived.state, JourneyState.ARRIVED);
      expect(await endpoints.journey.getActive(userASession), isNull);
    });

    test('cross-user isolation', () async {
      final bContact = await endpoints.contact.add(
        userBSession,
        'Bob',
        'bob@example.com',
      );
      final eta = DateTime.now().toUtc().add(const Duration(minutes: 30));
      final bJourney = await endpoints.journey.create(
        userBSession,
        'Station',
        eta,
        300,
        60,
        [bContact.id!],
        demoMode: false,
      );

      await expectLater(
        () => endpoints.journey.start(userASession, bJourney.id!),
        throwsException,
      );
    });
  });
}
