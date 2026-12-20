// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../theme/app_theme.dart';

/// Shared interactive OpenStreetMap widget for both sender (`LiveMapScreen`,
/// `ActiveJourneyScreen`) and trusted-contact watcher (`ContactStatusScreen`).
class LiveJourneyMap extends StatefulWidget {
  const LiveJourneyMap({
    super.key,
    required this.pings,
    this.fallbackPoint,
    this.fallbackAccuracyMeters,
    this.accentColor,
    this.height = 280,
  });

  /// Location pings for the journey (any order; sorted oldest-to-newest internally).
  final List<LocationPing> pings;

  /// Optional local foreground point when no server ping exists yet.
  final LatLng? fallbackPoint;

  /// Optional accuracy in meters for [fallbackPoint].
  final double? fallbackAccuracyMeters;

  /// Semantic state color (cobalt / safe / grace / alert).
  final Color? accentColor;

  /// Height of the rounded map container.
  final double height;

  @override
  State<LiveJourneyMap> createState() => _LiveJourneyMapState();
}

class _LiveJourneyMapState extends State<LiveJourneyMap> {
  final MapController _mapController = MapController();
  bool _hasCenteredOnce = false;

  /// Subtle inverted + desaturated matrix so OSM tiles fit OLED dark mode.
  static const List<double> _darkTileMatrix = [
    -0.9, 0, 0, 0, 235,
    0, -0.9, 0, 0, 235,
    0, 0, -0.9, 0, 240,
    0, 0, 0, 1, 0,
  ];

  List<LocationPing> get _sortedPings {
    final copy = List<LocationPing>.from(widget.pings);
    copy.sort((a, b) => a.recordedAt.compareTo(b.recordedAt));
    return copy;
  }

  LatLng? _latestPoint(List<LocationPing> sorted) {
    if (sorted.isNotEmpty) {
      final last = sorted.last;
      return LatLng(last.lat, last.lng);
    }
    return widget.fallbackPoint;
  }

  double? _latestAccuracy(List<LocationPing> sorted) {
    if (sorted.isNotEmpty) return sorted.last.accuracyMeters;
    return widget.fallbackAccuracyMeters;
  }

  @override
  void didUpdateWidget(covariant LiveJourneyMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    final sorted = _sortedPings;
    final latest = _latestPoint(sorted);
    if (!_hasCenteredOnce && latest != null) {
      _hasCenteredOnce = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _mapController.move(latest, 15.5);
      });
    }
  }

  void _recenter(LatLng target) {
    HapticFeedback.lightImpact();
    _mapController.move(target, 16);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = widget.accentColor ?? c.cobalt;

    final sorted = _sortedPings;
    final routePoints =
        sorted.map((p) => LatLng(p.lat, p.lng)).toList(growable: false);
    final latest = _latestPoint(sorted);
    final accuracy = _latestAccuracy(sorted);

    final initialCenter = latest ?? const LatLng(26.2183, 78.1828);

    final tileLayer = TileLayer(
      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      userAgentPackageName: 'com.waitsafe.app',
      maxZoom: 19,
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTheme.radiusCard),
      child: SizedBox(
        height: widget.height,
        child: Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: initialCenter,
                initialZoom: latest != null ? 15.5 : 12,
                onMapReady: () {
                  if (latest != null && !_hasCenteredOnce) {
                    _hasCenteredOnce = true;
                    _mapController.move(latest, 15.5);
                  }
                },
              ),
              children: [
                if (isDark)
                  ColorFiltered(
                    colorFilter: const ColorFilter.matrix(_darkTileMatrix),
                    child: tileLayer,
                  )
                else
                  tileLayer,
                if (routePoints.length >= 2)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        strokeWidth: 4.5,
                        color: accent.withValues(alpha: 0.85),
                      ),
                    ],
                  ),
                if (latest != null && accuracy != null && accuracy > 0)
                  CircleLayer(
                    circles: [
                      CircleMarker(
                        point: latest,
                        radius: accuracy.clamp(8, 500),
                        useRadiusInMeter: true,
                        color: accent.withValues(alpha: 0.14),
                        borderColor: accent.withValues(alpha: 0.45),
                        borderStrokeWidth: 1.5,
                      ),
                    ],
                  ),
                if (latest != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: latest,
                        width: 44,
                        height: 44,
                        child: Center(
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: accent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: accent.withValues(alpha: 0.35),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),

            // Coordinate telemetry pill (top-left)
            if (latest != null)
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: c.surfaceContainer.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  ),
                  child: Text(
                    '${latest.latitude.toStringAsFixed(5)}, '
                    '${latest.longitude.toStringAsFixed(5)}',
                    style: AppTheme.tabular(
                      text.labelSmall?.copyWith(color: c.textPrimary) ??
                          const TextStyle(),
                    ),
                  ),
                ),
              ),

            // Recenter button (bottom-right)
            if (latest != null)
              Positioned(
                bottom: 12,
                right: 12,
                child: Material(
                  color: c.surfaceContainer.withValues(alpha: 0.92),
                  shape: const CircleBorder(),
                  child: IconButton(
                    icon: Icon(Icons.my_location_rounded, color: accent),
                    tooltip: 'Recenter',
                    onPressed: () => _recenter(latest),
                  ),
                ),
              ),

            // Empty state overlay
            if (latest == null)
              Positioned.fill(
                child: Container(
                  color: c.surface.withValues(alpha: 0.78),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.location_off_outlined,
                        color: c.textSecondary,
                        size: 36,
                      ),
                      const SizedBox(height: AppTheme.spaceSm),
                      Text('No location yet', style: text.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        'Waiting for the first foreground GPS ping.',
                        style: text.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
