import 'package:test/test.dart';
import 'package:waitsafe_server/src/domain/journey_state_machine.dart';
import 'package:waitsafe_server/src/generated/protocol.dart';

void main() {
  group('JourneyStateMachine', () {
    test('allows all valid transitions', () {
      expect(
        JourneyStateMachine.transition(JourneyState.PLANNED, JourneyEvent.start),
        JourneyState.ACTIVE,
      );
      expect(
        JourneyStateMachine.transition(
          JourneyState.ACTIVE,
          JourneyEvent.deadlineReached,
        ),
        JourneyState.CHECKIN_DUE,
      );
      expect(
        JourneyStateMachine.transition(
          JourneyState.CHECKIN_DUE,
          JourneyEvent.confirmSafe,
        ),
        JourneyState.ACTIVE,
      );
      expect(
        JourneyStateMachine.transition(
          JourneyState.CHECKIN_DUE,
          JourneyEvent.graceBegins,
        ),
        JourneyState.GRACE,
      );
      expect(
        JourneyStateMachine.transition(
          JourneyState.GRACE,
          JourneyEvent.confirmSafe,
        ),
        JourneyState.ACTIVE,
      );
      expect(
        JourneyStateMachine.transition(
          JourneyState.GRACE,
          JourneyEvent.graceExpired,
        ),
        JourneyState.ALERTED,
      );
      expect(
        JourneyStateMachine.transition(
          JourneyState.ACTIVE,
          JourneyEvent.etaOverdue,
        ),
        JourneyState.ALERTED,
      );
      expect(
        JourneyStateMachine.transition(
          JourneyState.ALERTED,
          JourneyEvent.confirmSafeOrArrive,
        ),
        JourneyState.ARRIVED,
      );
      for (final s in [
        JourneyState.PLANNED,
        JourneyState.ACTIVE,
        JourneyState.CHECKIN_DUE,
        JourneyState.GRACE,
      ]) {
        expect(
          JourneyStateMachine.transition(s, JourneyEvent.arrive),
          JourneyState.ARRIVED,
        );
        expect(
          JourneyStateMachine.transition(s, JourneyEvent.cancel),
          JourneyState.CANCELLED,
        );
      }
    });

    test('rejects disallowed transitions', () {
      expect(
        () => JourneyStateMachine.transition(
          JourneyState.PLANNED,
          JourneyEvent.confirmSafe,
        ),
        throwsStateError,
      );
      expect(
        () => JourneyStateMachine.transition(
          JourneyState.ACTIVE,
          JourneyEvent.graceExpired,
        ),
        throwsStateError,
      );
      expect(
        () => JourneyStateMachine.transition(
          JourneyState.ALERTED,
          JourneyEvent.cancel,
        ),
        throwsStateError,
      );
    });

    test('terminal states accept no further events', () {
      for (final terminal in [JourneyState.ARRIVED, JourneyState.CANCELLED]) {
        for (final event in JourneyEvent.values) {
          expect(
            () => JourneyStateMachine.transition(terminal, event),
            throwsStateError,
          );
        }
      }
    });
  });
}
