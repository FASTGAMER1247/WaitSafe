import 'package:serverpod/serverpod.dart';

import '../auth/auth_helper.dart';
import '../domain/journey_state_machine.dart';
import '../generated/protocol.dart';

/// Foreground location ping endpoint (F3).
class LocationEndpoint extends Endpoint {
  static void validateCoordinates(
    double lat,
    double lng, {
    double? accuracyMeters,
  }) {
    if (lat.isNaN || lat < -90 || lat > 90) {
      throw ArgumentError('Latitude must be between -90 and 90.');
    }
    if (lng.isNaN || lng < -180 || lng > 180) {
      throw ArgumentError('Longitude must be between -180 and 180.');
    }
    if (accuracyMeters != null && (accuracyMeters.isNaN || accuracyMeters < 0)) {
      throw ArgumentError('Accuracy must be non-negative.');
    }
  }

  /// Stores a foreground [LocationPing] in UTC for the user's active journey.
  Future<LocationPing> ping(
    Session session,
    double lat,
    double lng, {
    double? accuracyMeters,
    int? journeyId,
  }) async {
    final user = await AuthHelper.requireUser(session);
    validateCoordinates(lat, lng, accuracyMeters: accuracyMeters);

    Journey? journey;
    if (journeyId != null) {
      journey = await Journey.db.findById(session, journeyId);
      if (journey == null || journey.userId != user.id!) {
        throw Exception('Journey not found or access denied.');
      }
    } else {
      journey = await Journey.db.findFirstRow(
        session,
        where: (j) =>
            j.userId.equals(user.id!) &
            j.state.inSet(JourneyStateMachine.nonTerminalStates.toSet()),
      );
    }

    if (journey == null) {
      throw StateError('No active journey found for location ping.');
    }

    return await LocationPing.db.insertRow(
      session,
      LocationPing(
        journeyId: journey.id!,
        lat: lat,
        lng: lng,
        accuracyMeters: accuracyMeters,
        recordedAt: DateTime.now().toUtc(),
      ),
    );
  }
}
