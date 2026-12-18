import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/email_alert_service.dart';
import 'journey_state_machine.dart';

/// Plan B deadline processor: checks overdue journeys against `nextDeadlineAt`
/// and `etaAt` in UTC, reusing [JourneyStateMachine].
///
/// Designed to be called from a periodic in-server timer today, or directly
/// from a Serverpod FutureCall if upgraded to Growth later.
class DeadlineChecker {
  /// Scans all non-terminal, non-alerted journeys and processes any that are
  /// overdue. Returns the number of journeys that transitioned.
  static Future<int> processOverdueJourneys(
    Session session, {
    DateTime? nowOverride,
    EmailSender? emailSender,
  }) async {
    final now = (nowOverride ?? DateTime.now()).toUtc();
    final activeStates = {
      JourneyState.ACTIVE,
      JourneyState.CHECKIN_DUE,
      JourneyState.GRACE,
    };

    final candidates = await Journey.db.find(
      session,
      where: (j) => j.state.inSet(activeStates),
    );

    var transitioned = 0;
    for (final candidate in candidates) {
      if (candidate.id == null) continue;
      final changed = await processJourney(
        session,
        candidate.id!,
        nowOverride: now,
        emailSender: emailSender,
      );
      if (changed) transitioned++;
    }
    return transitioned;
  }

  /// Re-reads a single journey from the DB and applies any due transition.
  /// Safe to call repeatedly (idempotent).
  static Future<bool> processJourney(
    Session session,
    int journeyId, {
    DateTime? nowOverride,
    EmailSender? emailSender,
  }) async {
    final journey = await Journey.db.findById(session, journeyId);
    if (journey == null) return false;
    if (JourneyStateMachine.isTerminal(journey.state) ||
        journey.state == JourneyState.PLANNED ||
        journey.state == JourneyState.ALERTED) {
      return false;
    }

    final now = (nowOverride ?? DateTime.now()).toUtc();

    // 1. ETA overdue check for ACTIVE journeys (ETA + grace period passed).
    if (journey.state == JourneyState.ACTIVE) {
      final etaCutoff = journey.etaAt.toUtc().add(
            Duration(seconds: journey.gracePeriodSeconds),
          );
      if (!now.isBefore(etaCutoff)) {
        journey.state = JourneyStateMachine.transition(
          journey.state,
          JourneyEvent.etaOverdue,
        );
        journey.nextDeadlineAt = null;
        journey.updatedAt = now;
        await Journey.db.updateRow(session, journey);
        final alert = await recordAlertEventIdempotent(
          session,
          journeyId: journey.id!,
          type: 'eta_overdue',
          deadlineKey: journey.etaAt.toUtc().toIso8601String(),
          sentAt: now,
        );
        if (alert != null) {
          await AlertDeliveryService.deliverAlertEvent(
            session,
            alert,
            sender: emailSender,
          );
        }
        return true;
      }
    }

    final deadline = journey.nextDeadlineAt?.toUtc();
    if (deadline == null || now.isBefore(deadline)) {
      return false;
    }

    // 2. Check-in deadline reached: ACTIVE -> CHECKIN_DUE -> GRACE.
    if (journey.state == JourneyState.ACTIVE) {
      final dueState = JourneyStateMachine.transition(
        journey.state,
        JourneyEvent.deadlineReached,
      );
      final graceState = JourneyStateMachine.transition(
        dueState,
        JourneyEvent.graceBegins,
      );

      journey.state = graceState;
      journey.nextDeadlineAt = deadline.add(
        Duration(seconds: journey.gracePeriodSeconds),
      );
      journey.updatedAt = now;
      await Journey.db.updateRow(session, journey);
      await CheckIn.db.insertRow(
        session,
        CheckIn(
          journeyId: journey.id!,
          deadlineAt: deadline,
          confirmedAt: null,
          status: 'missed',
        ),
      );
      return true;
    }

    // 3. Grace period expired: GRACE -> ALERTED + idempotent AlertEvent.
    if (journey.state == JourneyState.GRACE) {
      journey.state = JourneyStateMachine.transition(
        journey.state,
        JourneyEvent.graceExpired,
      );
      journey.nextDeadlineAt = null;
      journey.updatedAt = now;
      await Journey.db.updateRow(session, journey);
      final alert = await recordAlertEventIdempotent(
        session,
        journeyId: journey.id!,
        type: 'missed_checkin',
        deadlineKey: deadline.toIso8601String(),
        sentAt: now,
      );
      if (alert != null) {
        await AlertDeliveryService.deliverAlertEvent(
          session,
          alert,
          sender: emailSender,
        );
      }
      return true;
    }

    return false;
  }

  /// Inserts an [AlertEvent] if one does not already exist for
  /// ([journeyId], [type], [deadlineKey]). Returns null if already recorded.
  static Future<AlertEvent?> recordAlertEventIdempotent(
    Session session, {
    required int journeyId,
    required String type,
    required String deadlineKey,
    required DateTime sentAt,
  }) async {
    final existing = await AlertEvent.db.findFirstRow(
      session,
      where: (a) =>
          a.journeyId.equals(journeyId) &
          a.type.equals(type) &
          a.deadlineKey.equals(deadlineKey),
    );
    if (existing != null) {
      return null;
    }

    final lastPing = await LocationPing.db.findFirstRow(
      session,
      where: (p) => p.journeyId.equals(journeyId),
      orderBy: (p) => p.recordedAt.desc(),
    );

    return await AlertEvent.db.insertRow(
      session,
      AlertEvent(
        journeyId: journeyId,
        type: type,
        deadlineKey: deadlineKey,
        lat: lastPing?.lat,
        lng: lastPing?.lng,
        sentAt: sentAt.toUtc(),
        status: 'pending',
      ),
    );
  }
}
