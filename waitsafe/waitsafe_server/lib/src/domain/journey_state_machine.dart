import '../generated/protocol.dart';

/// Events that drive [JourneyState] transitions on the server.
enum JourneyEvent {
  start,
  deadlineReached,
  confirmSafe,
  graceBegins,
  graceExpired,
  etaOverdue,
  confirmSafeOrArrive,
  arrive,
  cancel,
}

/// Pure, unit-testable state machine for [Journey] lifecycle.
class JourneyStateMachine {
  static const Set<JourneyState> terminalStates = {
    JourneyState.ARRIVED,
    JourneyState.CANCELLED,
  };

  static const List<JourneyState> nonTerminalStates = [
    JourneyState.PLANNED,
    JourneyState.ACTIVE,
    JourneyState.CHECKIN_DUE,
    JourneyState.GRACE,
    JourneyState.ALERTED,
  ];

  static bool isTerminal(JourneyState state) => terminalStates.contains(state);

  /// Returns the next [JourneyState] for ([current], [event]) or throws
  /// [StateError] if the transition is not allowed.
  static JourneyState transition(JourneyState current, JourneyEvent event) {
    if (isTerminal(current)) {
      throw StateError(
        'Cannot apply $event to terminal state ${current.name}.',
      );
    }

    switch ((current, event)) {
      case (JourneyState.PLANNED, JourneyEvent.start):
        return JourneyState.ACTIVE;
      case (JourneyState.ACTIVE, JourneyEvent.deadlineReached):
        return JourneyState.CHECKIN_DUE;
      case (JourneyState.CHECKIN_DUE, JourneyEvent.confirmSafe):
      case (JourneyState.GRACE, JourneyEvent.confirmSafe):
        return JourneyState.ACTIVE;
      case (JourneyState.CHECKIN_DUE, JourneyEvent.graceBegins):
        return JourneyState.GRACE;
      case (JourneyState.GRACE, JourneyEvent.graceExpired):
      case (JourneyState.ACTIVE, JourneyEvent.etaOverdue):
        return JourneyState.ALERTED;
      case (JourneyState.ALERTED, JourneyEvent.confirmSafeOrArrive):
        return JourneyState.ARRIVED;
      case (JourneyState.PLANNED, JourneyEvent.arrive):
      case (JourneyState.ACTIVE, JourneyEvent.arrive):
      case (JourneyState.CHECKIN_DUE, JourneyEvent.arrive):
      case (JourneyState.GRACE, JourneyEvent.arrive):
        return JourneyState.ARRIVED;
      case (JourneyState.PLANNED, JourneyEvent.cancel):
      case (JourneyState.ACTIVE, JourneyEvent.cancel):
      case (JourneyState.CHECKIN_DUE, JourneyEvent.cancel):
      case (JourneyState.GRACE, JourneyEvent.cancel):
        return JourneyState.CANCELLED;
      default:
        throw StateError(
          'Invalid transition: ${current.name} + ${event.name}.',
        );
    }
  }
}
