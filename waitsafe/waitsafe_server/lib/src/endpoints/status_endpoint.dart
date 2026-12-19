import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../auth/auth_helper.dart';
import '../domain/journey_state_machine.dart';
import '../generated/protocol.dart';

/// Authorised journey status & streaming endpoint (F4).
class StatusEndpoint extends Endpoint {
  Future<Journey> _requireAuthorizedJourney(
    Session session,
    int journeyId,
  ) async {
    final user = await AuthHelper.requireUser(session);
    final journey = await Journey.db.findById(session, journeyId);
    if (journey == null) {
      throw Exception('Journey not found or access denied.');
    }
    if (journey.userId == user.id) {
      return journey;
    }

    // Check if the authenticated user is a trusted contact on this journey.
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

  /// Returns active (non-terminal) journeys where the signed-in user's email
  /// is listed as a trusted contact.
  Future<List<Journey>> listWatchingJourneys(Session session) async {
    final user = await AuthHelper.requireUser(session);
    final userEmail = user.email.trim().toLowerCase();
    if (userEmail.isEmpty) return [];

    final contacts = await TrustedContact.db.find(
      session,
      where: (c) => c.email.equals(userEmail),
    );
    if (contacts.isEmpty) return [];

    final contactIds = contacts
        .map((c) => c.id)
        .whereType<int>()
        .toSet();
    if (contactIds.isEmpty) return [];

    final links = await JourneyContact.db.find(
      session,
      where: (jc) => jc.contactId.inSet(contactIds),
    );
    if (links.isEmpty) return [];

    final journeyIds = links.map((l) => l.journeyId).toSet();
    return await Journey.db.find(
      session,
      where: (j) =>
          j.id.inSet(journeyIds) &
          j.state.inSet(JourneyStateMachine.nonTerminalStates.toSet()),
      orderBy: (j) => j.updatedAt.desc(),
    );
  }

  /// Returns a single authorized snapshot of [journeyId].
  Future<Journey> getSnapshot(Session session, int journeyId) async {
    return await _requireAuthorizedJourney(session, journeyId);
  }

  /// Returns the latest [LocationPing] for [journeyId] if authorized.
  Future<LocationPing?> getLatestLocation(
    Session session,
    int journeyId,
  ) async {
    await _requireAuthorizedJourney(session, journeyId);
    return await LocationPing.db.findFirstRow(
      session,
      where: (p) => p.journeyId.equals(journeyId),
      orderBy: (p) => p.recordedAt.desc(),
    );
  }

  /// Streams live [Journey] state updates to an authorized watcher.
  Stream<Journey> watch(Session session, int journeyId) async* {
    var current = await _requireAuthorizedJourney(session, journeyId);
    yield current;

    var lastUpdated = current.updatedAt;
    var lastState = current.state;

    while (!JourneyStateMachine.isTerminal(lastState)) {
      await Future<void>.delayed(const Duration(seconds: 2));
      final latest = await Journey.db.findById(session, journeyId);
      if (latest == null) break;
      if (latest.state != lastState || latest.updatedAt != lastUpdated) {
        lastState = latest.state;
        lastUpdated = latest.updatedAt;
        yield latest;
      }
    }
  }
}
