import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../services/location_helper.dart';
import '../theme/app_theme.dart';
import '../widgets/live_journey_map.dart';
import 'active_journey_screen.dart';
import 'new_journey_screen.dart';
import 'route_details_screen.dart';

/// Quiet Luxury interactive OpenStreetMap Live Map tab (sender side).
class LiveMapScreen extends StatefulWidget {
  const LiveMapScreen({
    super.key,
    required this.activeJourney,
    required this.demoMode,
    required this.onJourneyChanged,
    required this.onJourneyStarted,
  });

  final Journey? activeJourney;
  final bool demoMode;
  final VoidCallback onJourneyChanged;
  final ValueChanged<Journey> onJourneyStarted;

  @override
  State<LiveMapScreen> createState() => _LiveMapScreenState();
}

class _LiveMapScreenState extends State<LiveMapScreen> {
  Position? _position;
  DateTime? _lastPingAt;
  List<LocationPing> _pings = [];
  Timer? _liveTimer;
  bool _refreshing = false;

  @override
  void initState() {
    super.initState();
    _refreshLocation();
    _liveTimer = Timer.periodic(
      const Duration(seconds: 12),
      (_) => _refreshLocation(silent: true),
    );
  }

  @override
  void dispose() {
    _liveTimer?.cancel();
    super.dispose();
  }

  Future<void> _refreshLocation({bool silent = false}) async {
    if (_refreshing) return;
    if (!silent && mounted) setState(() => _refreshing = true);
    final pos = await LocationHelper.tryGetCurrentPosition();
    final journeyId = widget.activeJourney?.id;
    if (pos != null && journeyId != null) {
      try {
        await client.location.ping(
          pos.latitude,
          pos.longitude,
          accuracyMeters: pos.accuracy,
          journeyId: journeyId,
        );
      } catch (_) {
        // Non-fatal: still display local coordinates.
      }
    }

    List<LocationPing> updatedPings = _pings;
    if (journeyId != null) {
      try {
        final tl = await client.journey.getTimeline(journeyId);
        updatedPings = tl.locationPings;
      } catch (_) {
        // Non-fatal: keep previous trail if timeline fetch fails.
      }
    }

    if (!mounted) return;
    setState(() {
      _position = pos ?? _position;
      _pings = updatedPings;
      if (pos != null) _lastPingAt = DateTime.now().toUtc();
      _refreshing = false;
    });
  }

  void _copyLink(String url) {
    HapticFeedback.lightImpact();
    Clipboard.setData(ClipboardData(text: url));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Google Maps link copied to clipboard.')),
    );
  }

  Color _stateColor(BuildContext context, Journey? j) {
    final c = context.wsColors;
    if (j == null) return c.cobalt;
    return switch (j.state) {
      JourneyState.ARRIVED => c.safe,
      JourneyState.GRACE || JourneyState.CHECKIN_DUE => c.grace,
      JourneyState.ALERTED => c.alert,
      _ => c.cobalt,
    };
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;
    final j = widget.activeJourney;
    final pos = _position;

    final mapUrl = pos != null
        ? 'https://maps.google.com/?q=${pos.latitude},${pos.longitude}'
        : (_pings.isNotEmpty
            ? 'https://maps.google.com/?q=${_pings.first.lat},${_pings.first.lng}'
            : null);

    return SafeArea(
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(AppTheme.spaceOuter),
        children: [
          Row(
            children: [
              Expanded(child: Text('Live Map', style: text.headlineLarge)),
              IconButton(
                icon: _refreshing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.my_location_rounded),
                tooltip: 'Refresh Location',
                onPressed: _refreshing
                    ? null
                    : () {
                        HapticFeedback.lightImpact();
                        _refreshLocation();
                      },
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spaceXs),
          Text(
            'Live OpenStreetMap trail · updates every 12s while open.',
            style: text.bodyMedium,
          ),
          const SizedBox(height: AppTheme.spaceLg),

          // Interactive OpenStreetMap
          LiveJourneyMap(
            pings: _pings,
            fallbackPoint:
                pos != null ? LatLng(pos.latitude, pos.longitude) : null,
            fallbackAccuracyMeters: pos?.accuracy,
            accentColor: _stateColor(context, j),
            height: 300,
          ),
          const SizedBox(height: AppTheme.spaceLg),

          // Journey status / CTA Card
          Card(
            color: c.cobaltTint,
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spaceOuter),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: j != null ? c.cobalt : c.surfaceNested,
                      borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                    ),
                    child: Text(
                      j != null
                          ? 'ACTIVE · #${j.id ?? '-'}'
                          : 'NO ACTIVE JOURNEY',
                      style: text.labelSmall?.copyWith(
                        color: j != null ? Colors.white : c.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spaceMd),
                  Text(
                    j != null ? j.destination : 'Ready when you are',
                    style: text.headlineMedium?.copyWith(
                      color: j != null ? c.cobaltDeep : c.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppTheme.spaceXs),
                  Text(
                    j != null
                        ? '${_pings.length} pings recorded · ${j.state.name.toUpperCase()}'
                        : 'Start a journey to broadcast live GPS breadcrumbs to your contacts.',
                    style: AppTheme.tabular(
                      text.bodyMedium ?? const TextStyle(),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spaceLg),
                  if (j != null)
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.navigation_rounded),
                            label: const Text('Open Journey'),
                            onPressed: () {
                              HapticFeedback.lightImpact();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ActiveJourneyScreen(
                                    initialJourney: j,
                                    onJourneyChanged: widget.onJourneyChanged,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        if (j.id != null) ...[
                          const SizedBox(width: AppTheme.spaceSm),
                          IconButton.filledTonal(
                            icon: const Icon(Icons.timeline_rounded),
                            tooltip: 'Route Details',
                            onPressed: () {
                              HapticFeedback.lightImpact();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      RouteDetailsScreen(journeyId: j.id!),
                                ),
                              );
                            },
                          ),
                        ],
                      ],
                    )
                  else
                    ElevatedButton.icon(
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Start New Journey'),
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => NewJourneyScreen(
                              demoMode: widget.demoMode,
                              onJourneyStarted: widget.onJourneyStarted,
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spaceLg),

          // Telemetry & Share Link Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spaceOuter),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: c.cobalt,
                        size: 20,
                      ),
                      const SizedBox(width: AppTheme.spaceSm),
                      Text('Location Telemetry', style: text.titleMedium),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceSm),
                  if (pos != null)
                    Text(
                      'Accuracy: ±${pos.accuracy.toStringAsFixed(0)}m'
                      '${_lastPingAt != null ? ' · Updated ${_lastPingAt!.hour.toString().padLeft(2, '0')}:${_lastPingAt!.minute.toString().padLeft(2, '0')}:${_lastPingAt!.second.toString().padLeft(2, '0')} UTC' : ''}',
                      style: AppTheme.tabular(
                        text.bodyMedium ?? const TextStyle(),
                      ),
                    )
                  else
                    Text(
                      'Foreground GPS unavailable or permission denied.',
                      style: text.bodyMedium,
                    ),
                  if (mapUrl != null) ...[
                    const SizedBox(height: AppTheme.spaceMd),
                    Container(
                      padding: const EdgeInsets.all(AppTheme.spaceMd),
                      decoration: BoxDecoration(
                        color: c.surfaceNested,
                        borderRadius:
                            BorderRadius.circular(AppTheme.radiusNested),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: SelectableText(
                              mapUrl,
                              style: text.bodyMedium?.copyWith(color: c.cobalt),
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.copy_rounded,
                              size: 18,
                              color: c.cobalt,
                            ),
                            tooltip: 'Copy link',
                            onPressed: () => _copyLink(mapUrl),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppTheme.spaceMd),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(
                      _refreshing ? 'Refreshing…' : 'Refresh Location',
                    ),
                    onPressed: _refreshing ? null : () => _refreshLocation(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
