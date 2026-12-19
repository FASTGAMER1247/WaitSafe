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

  /// Returns the authenticated user's recent journeys ordered newest-first.
  Future<List<Journey>> listRecent(
    Session session, {
    int limit = 10,
  }) async {
    final user = await AuthHelper.requireUser(session);
    final safeLimit = limit.clamp(1, 50);
    return await Journey.db.find(
      session,
      where: (j) => j.userId.equals(user.id!),
      orderBy: (j) => j.createdAt.desc(),
      limit: safeLimit,
    );
  }

  /// Returns the check-ins, location pings, and alert events for [journeyId]
  /// if the caller is the journey owner or an authorized trusted contact.
  Future<JourneyTimeline> getTimeline(
    Session session,
    int journeyId,
  ) async {
    final journey = await _requireOwnerOrContact(session, journeyId);
    final checkIns = await CheckIn.db.find(
      session,
      where: (c) => c.journeyId.equals(journeyId),
      orderBy: (c) => c.deadlineAt.desc(),
    );
    final locationPings = await LocationPing.db.find(
      session,
      where: (p) => p.journeyId.equals(journeyId),
      orderBy: (p) => p.recordedAt.desc(),
    );
    final alertEvents = await AlertEvent.db.find(
      session,
      where: (a) => a.journeyId.equals(journeyId),
      orderBy: (a) => a.sentAt.desc(),
    );
    return JourneyTimeline(
      journey: journey,
      checkIns: checkIns,
      locationPings: locationPings,
      alertEvents: alertEvents,
    );
  }

  Future<Journey> _requireOwnerOrContact(
    Session session,
    int journeyId,
  ) async {
    final user = await AuthHelper.requireUser(session);
    final journey = await Journey.db.findById(session, journeyId);
    if (journey == null) {
      throw Exception('Journey not found or access denied.');
    }
    if (journey.userId == user.id!) {
      return journey;
    }

    final userEmail = user.email.trim().toLowerCase();
    if (userEmail.isNotEmpty) {
      final links = await JourneyContact.db.find(
        session,
        where: (jc) => jc.journeyId.equals(journeyId),
      );
      if (links.isNotEmpty) {
        final contactIds = links.map((l) => l.contactId).toSet();
        final match = await TrustedContact.db.findFirstRow(
          session,
          where: (c) =>
              c.id.inSet(contactIds) & c.email.equals(userEmail),
        );
        if (match != null) {
          return journey;
        }
      }
    }

    throw Exception('Journey not found or access denied.');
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
