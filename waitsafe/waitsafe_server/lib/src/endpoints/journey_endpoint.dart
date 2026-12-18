import 'package:serverpod/serverpod.dart';

import '../auth/auth_helper.dart';
import '../domain/deadline_checker.dart';
import '../domain/journey_state_machine.dart';
import '../generated/protocol.dart';
import '../services/email_alert_service.dart';

/// Server-side journey lifecycle endpoint (F1).
class JourneyEndpoint extends Endpoint {
  /// Creates a new [Journey] in [JourneyState.PLANNED].
  Future<Journey> create(
    Session session,
    String destination,
    DateTime etaAt,
    int checkInIntervalSeconds,
    int gracePeriodSeconds,
    List<int> contactIds, {
    bool demoMode = false,
  }) async {
    final user = await AuthHelper.requireUser(session);
    final now = DateTime.now().toUtc();
    final etaUtc = etaAt.toUtc();

    final trimmedDest = destination.trim();
    if (trimmedDest.isEmpty) {
      throw ArgumentError('Destination cannot be empty.');
    }
    if (!etaUtc.isAfter(now)) {
      throw ArgumentError('ETA must be in the future.');
    }
    if (checkInIntervalSeconds < 10 || checkInIntervalSeconds > 86400) {
      throw ArgumentError('Check-in interval must be between 10s and 24h.');
    }
    if (gracePeriodSeconds < 5 || gracePeriodSeconds > 3600) {
      throw ArgumentError('Grace period must be between 5s and 1h.');
    }
    if (contactIds.isEmpty) {
      throw ArgumentError('At least one trusted contact must be selected.');
    }

    final existingActive = await getActive(session);
    if (existingActive != null) {
      throw StateError('An active or planned journey already exists.');
    }

    final uniqueContactIds = contactIds.toSet().toList();
    final ownedContacts = await TrustedContact.db.find(
      session,
      where: (c) =>
          c.userId.equals(user.id!) & c.id.inSet(uniqueContactIds.toSet()),
    );
    if (ownedContacts.length != uniqueContactIds.length) {
      throw ArgumentError('One or more selected contacts are invalid.');
    }

    final journey = await Journey.db.insertRow(
      session,
      Journey(
        userId: user.id!,
        destination: trimmedDest,
        state: JourneyState.PLANNED,
        etaAt: etaUtc,
        checkInIntervalSeconds: checkInIntervalSeconds,
        gracePeriodSeconds: gracePeriodSeconds,
        nextDeadlineAt: null,
        demoMode: demoMode,
        startedAt: null,
        endedAt: null,
        createdAt: now,
        updatedAt: now,
      ),
    );

    for (final contactId in uniqueContactIds) {
      await JourneyContact.db.insertRow(
        session,
        JourneyContact(journeyId: journey.id!, contactId: contactId),
      );
    }

    return journey;
  }

  /// Transitions a [JourneyState.PLANNED] journey to [JourneyState.ACTIVE].
  Future<Journey> start(Session session, int journeyId) async {
    final journey = await _requireOwnedJourney(session, journeyId);
    final now = DateTime.now().toUtc();
    final nextState = JourneyStateMachine.transition(
      journey.state,
      JourneyEvent.start,
    );

    journey.state = nextState;
    journey.startedAt = now;
    journey.nextDeadlineAt = now.add(
      Duration(seconds: journey.checkInIntervalSeconds),
    );
    journey.updatedAt = now;

    // Seam for Plan B periodic deadline check / FutureCalls (Prompt 05).
    return await Journey.db.updateRow(session, journey);
  }

  /// Confirms the traveller is safe from [CHECKIN_DUE], [GRACE], or [ALERTED].
  Future<Journey> confirmSafe(Session session, int journeyId) async {
    final journey = await _requireOwnedJourney(session, journeyId);
    final wasAlerted = journey.state == JourneyState.ALERTED;
    final now = DateTime.now().toUtc();
    final event = wasAlerted
        ? JourneyEvent.confirmSafeOrArrive
        : JourneyEvent.confirmSafe;
    final nextState = JourneyStateMachine.transition(journey.state, event);

    journey.state = nextState;
    journey.updatedAt = now;
    if (nextState == JourneyState.ARRIVED) {
      journey.endedAt = now;
      journey.nextDeadlineAt = null;
    } else {
      journey.nextDeadlineAt = now.add(
        Duration(seconds: journey.checkInIntervalSeconds),
      );
    }
    final updated = await Journey.db.updateRow(session, journey);
    if (wasAlerted) {
      final alert = await DeadlineChecker.recordAlertEventIdempotent(
        session,
        journeyId: updated.id!,
        type: 'marked_safe',
        deadlineKey: now.toIso8601String(),
        sentAt: now,
      );
      if (alert != null) {
        await AlertDeliveryService.deliverAlertEvent(session, alert);
      }
    }
    return updated;
  }

  /// Marks the journey as [JourneyState.ARRIVED].
  Future<Journey> arrive(Session session, int journeyId) async {
    final journey = await _requireOwnedJourney(session, journeyId);
    final wasAlerted = journey.state == JourneyState.ALERTED;
    final now = DateTime.now().toUtc();
    final event = wasAlerted
        ? JourneyEvent.confirmSafeOrArrive
        : JourneyEvent.arrive;
    final nextState = JourneyStateMachine.transition(journey.state, event);

    journey.state = nextState;
    journey.endedAt = now;
    journey.nextDeadlineAt = null;
    journey.updatedAt = now;
    final updated = await Journey.db.updateRow(session, journey);
    if (wasAlerted) {
      final alert = await DeadlineChecker.recordAlertEventIdempotent(
        session,
        journeyId: updated.id!,
        type: 'marked_safe',
        deadlineKey: now.toIso8601String(),
        sentAt: now,
      );
      if (alert != null) {
        await AlertDeliveryService.deliverAlertEvent(session, alert);
      }
    }
    return updated;
  }

  /// Cancels the journey ([JourneyState.CANCELLED]).
  Future<Journey> cancel(Session session, int journeyId) async {
    final journey = await _requireOwnedJourney(session, journeyId);
    final now = DateTime.now().toUtc();
    final nextState = JourneyStateMachine.transition(
      journey.state,
      JourneyEvent.cancel,
    );

    journey.state = nextState;
    journey.endedAt = now;
    journey.nextDeadlineAt = null;
    journey.updatedAt = now;
    return await Journey.db.updateRow(session, journey);
  }

  /// Returns the authenticated user's current non-terminal [Journey], if any.
  Future<Journey?> getActive(Session session) async {
    final user = await AuthHelper.requireUser(session);
    return await Journey.db.findFirstRow(
      session,
      where: (j) =>
          j.userId.equals(user.id!) &
          j.state.inSet(JourneyStateMachine.nonTerminalStates.toSet()),
    );
  }

  Future<Journey> _requireOwnedJourney(Session session, int journeyId) async {
    final user = await AuthHelper.requireUser(session);
    final journey = await Journey.db.findById(session, journeyId);
    if (journey == null || journey.userId != user.id!) {
      throw Exception('Journey not found or access denied.');
    }
    return journey;
  }
}
