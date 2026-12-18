import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';
import 'package:waitsafe_server/src/domain/deadline_checker.dart';
import 'package:waitsafe_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('DeadlineChecker (Plan B)', (sessionBuilder, endpoints) {
    final userSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'deadline-user-a',
        {},
      ),
    );

    Future<Journey> createAndStart(
      DateTime eta, {
      int intervalSeconds = 300,
      int graceSeconds = 60,
    }) async {
      final contact = await endpoints.contact.add(
        userSession,
        'Alice',
        'alice@example.com',
      );
      final created = await endpoints.journey.create(
        userSession,
        'Station',
        eta,
        intervalSeconds,
        graceSeconds,
        [contact.id!],
        demoMode: false,
      );
      return await endpoints.journey.start(userSession, created.id!);
    }

    test('missed check-in -> GRACE -> ALERTED and creates single AlertEvent',
        () async {
      final session = sessionBuilder.build();
      final now = DateTime.now().toUtc();
      final started = await createAndStart(
        now.add(const Duration(hours: 1)),
        intervalSeconds: 300,
        graceSeconds: 60,
      );

      final deadline = started.nextDeadlineAt!.toUtc();

      // Advance to deadline: ACTIVE -> CHECKIN_DUE -> GRACE.
      final movedToGrace = await DeadlineChecker.processJourney(
        session,
        started.id!,
        nowOverride: deadline.add(const Duration(seconds: 1)),
      );
      expect(movedToGrace, isTrue);

      var current = await Journey.db.findById(session, started.id!);
      expect(current!.state, JourneyState.GRACE);

      // Advance past grace expiry: GRACE -> ALERTED.
      final graceExpiry = current.nextDeadlineAt!.toUtc();
      final movedToAlerted = await DeadlineChecker.processJourney(
        session,
        started.id!,
        nowOverride: graceExpiry.add(const Duration(seconds: 1)),
      );
      expect(movedToAlerted, isTrue);

      current = await Journey.db.findById(session, started.id!);
      expect(current!.state, JourneyState.ALERTED);

      // Duplicate run does nothing and does not duplicate AlertEvent.
      final duplicate = await DeadlineChecker.processJourney(
        session,
        started.id!,
        nowOverride: graceExpiry.add(const Duration(seconds: 10)),
      );
      expect(duplicate, isFalse);

      final alerts = await AlertEvent.db.find(
        session,
        where: (a) => a.journeyId.equals(started.id!),
      );
      expect(alerts.length, 1);
      expect(alerts.first.type, 'missed_checkin');
    });

    test('confirming safe during GRACE prevents alert', () async {
      final session = sessionBuilder.build();
      final now = DateTime.now().toUtc();
      final started = await createAndStart(
        now.add(const Duration(hours: 1)),
        intervalSeconds: 300,
        graceSeconds: 60,
      );

      final deadline = started.nextDeadlineAt!.toUtc();
      await DeadlineChecker.processJourney(
        session,
        started.id!,
        nowOverride: deadline.add(const Duration(seconds: 1)),
      );

      final confirmed = await endpoints.journey.confirmSafe(
        userSession,
        started.id!,
      );
      expect(confirmed.state, JourneyState.ACTIVE);

      // Firing before the new deadline does nothing.
      final stale = await DeadlineChecker.processJourney(
        session,
        started.id!,
        nowOverride: confirmed.nextDeadlineAt!.toUtc().subtract(
              const Duration(seconds: 10),
            ),
      );
      expect(stale, isFalse);

      final alerts = await AlertEvent.db.find(
        session,
        where: (a) => a.journeyId.equals(started.id!),
      );
      expect(alerts, isEmpty);
    });

    test('ETA overdue triggers ALERTED once', () async {
      final session = sessionBuilder.build();
      final now = DateTime.now().toUtc();
      final eta = now.add(const Duration(minutes: 10));
      final started = await createAndStart(
        eta,
        intervalSeconds: 3600,
        graceSeconds: 60,
      );

      final changed = await DeadlineChecker.processJourney(
        session,
        started.id!,
        nowOverride: eta.add(const Duration(seconds: 61)),
      );
      expect(changed, isTrue);

      final current = await Journey.db.findById(session, started.id!);
      expect(current!.state, JourneyState.ALERTED);

      final alerts = await AlertEvent.db.find(
        session,
        where: (a) => a.journeyId.equals(started.id!),
      );
      expect(alerts.length, 1);
      expect(alerts.first.type, 'eta_overdue');
    });

    test('already-arrived journey is ignored', () async {
      final session = sessionBuilder.build();
      final now = DateTime.now().toUtc();
      final started = await createAndStart(now.add(const Duration(hours: 1)));
      await endpoints.journey.arrive(userSession, started.id!);

      final changed = await DeadlineChecker.processJourney(
        session,
        started.id!,
        nowOverride: now.add(const Duration(hours: 2)),
      );
      expect(changed, isFalse);
    });
  });
}
