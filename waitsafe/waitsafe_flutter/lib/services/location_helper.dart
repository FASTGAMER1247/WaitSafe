import 'package:geolocator/geolocator.dart';

import '../client.dart';

/// Foreground location helper using `geolocator`.
/// Never throws; returns null coordinates if permission is denied or unavailable.
class LocationHelper {
  /// Attempts to read the current foreground position and return it.
  static Future<Position?> tryGetCurrentPosition() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return null;
      }

      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 8),
        ),
      );
    } catch (_) {
      return null;
    }
  }

  /// Sends a foreground location ping for [journeyId] if permission is granted.
  static Future<void> tryPingServer({int? journeyId}) async {
    final pos = await tryGetCurrentPosition();
    if (pos == null) return;
    try {
      await client.location.ping(
        pos.latitude,
        pos.longitude,
        accuracyMeters: pos.accuracy,
        journeyId: journeyId,
      );
    } catch (_) {
      // Non-fatal: alerts fall back to last known location.
    }
  }
}
