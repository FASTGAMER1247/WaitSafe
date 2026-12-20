import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import '../widgets/live_journey_map.dart';

/// Live contact status view streaming updates from `StatusEndpoint.watch` (F4)
/// with an interactive OpenStreetMap trail refreshed every 12s while open.
class ContactStatusScreen extends StatefulWidget {
  const ContactStatusScreen({super.key, required this.journeyId});

  final int journeyId;

  @override
  State<ContactStatusScreen> createState() => _ContactStatusScreenState();
}

class _ContactStatusScreenState extends State<ContactStatusScreen> {
  LocationPing? _latestPing;
  List<LocationPing> _pings = [];
  Timer? _tickTimer;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    _refreshTrail();
    _tickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
    _pollTimer = Timer.periodic(const Duration(seconds: 12), (_) {
      _refreshTrail();
    });
  }

  @override
  void dispose() {
    _tickTimer?.cancel();
    _pollTimer?.cancel();
    super.dispose();
  }

  Future<void> _refreshTrail() async {
    try {
      final tl = await client.journey.getTimeline(widget.journeyId);
      if (!mounted) return;
      setState(() {
        _pings = tl.locationPings;
        _latestPing = tl.locationPings.isNotEmpty
            ? tl.locationPings.first
            : _latestPing;
      });
      return;
    } catch (_) {
      // Fall back to single latest location ping if timeline fails.
    }
    try {
      final ping = await client.status.getLatestLocation(widget.journeyId);
      if (!mounted) return;
      setState(() {
        _latestPing = ping;
        if (ping != null && _pings.isEmpty) {
          _pings = [ping];
        }
      });
    } catch (_) {
      // Non-fatal: status stream still displays journey state.
    }
  }

  String _formatCountdown(DateTime? target) {
    if (target == null) return '--:--';
    final diff = target.toUtc().difference(DateTime.now().toUtc());
    if (diff.isNegative) return '00:00';
    final mins = diff.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = diff.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Journey #${widget.journeyId}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh trail',
            onPressed: () {
              HapticFeedback.lightImpact();
              _refreshTrail();
            },
          ),
        ],
      ),
      body: StreamBuilder<Journey>(
        stream: client.status.watch(widget.journeyId),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceOuter),
                child: Card(
                  color: c.alertTint,
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spaceOuter),
                    child: Text(
                      'Unable to watch journey: ${snapshot.error}',
                      style: text.bodyMedium?.copyWith(color: c.alert),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final journey = snapshot.data!;
          final ping = _latestPing;

          final (badgeColor, badgeBg) = switch (journey.state) {
            JourneyState.ARRIVED => (c.safe, c.safeTint),
            JourneyState.GRACE || JourneyState.CHECKIN_DUE => (
                c.grace,
                c.graceTint,
              ),
            JourneyState.ALERTED => (c.alert, c.alertTint),
            _ => (c.cobalt, c.cobaltTint),
          };

          return ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(AppTheme.spaceOuter),
            children: [
              // Live stream pill
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.circle, size: 8, color: badgeColor),
                        const SizedBox(width: 6),
                        Text(
                          'LIVE STREAM · ${journey.state.name.toUpperCase()}',
                          style: text.labelSmall?.copyWith(color: badgeColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.spaceMd),

              if (journey.demoMode) ...[
                Container(
                  padding: const EdgeInsets.all(AppTheme.spaceMd),
                  decoration: BoxDecoration(
                    color: c.graceTint,
                    borderRadius: BorderRadius.circular(AppTheme.radiusNested),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.science_outlined, color: c.grace, size: 18),
                      const SizedBox(width: AppTheme.spaceSm),
                      Expanded(
                        child: Text(
                          'DEMO MODE ACTIVE — compressed timings, not a live emergency.',
                          style: text.labelMedium?.copyWith(color: c.grace),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTheme.spaceMd),
              ],

              // Interactive OpenStreetMap live breadcrumb trail
              LiveJourneyMap(
                pings: _pings,
                accentColor: badgeColor,
                height: 290,
              ),
              const SizedBox(height: AppTheme.spaceLg),

              // Destination & Countdown Card
              Card(
                color: badgeBg,
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spaceSection),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('HEADING TO', style: text.labelSmall),
                      const SizedBox(height: AppTheme.spaceXs),
                      Text(journey.destination, style: text.headlineLarge),
                      const SizedBox(height: AppTheme.spaceLg),
                      if (journey.nextDeadlineAt != null) ...[
                        Text('NEXT CHECK-IN DUE', style: text.labelSmall),
                        const SizedBox(height: AppTheme.spaceXs),
                        Text(
                          _formatCountdown(journey.nextDeadlineAt),
                          style: text.displayLarge?.copyWith(color: badgeColor),
                        ),
                        const SizedBox(height: AppTheme.spaceSm),
                      ],
                      Text(
                        '${_pings.length} pings · Last updated: '
                        '${journey.updatedAt.toUtc().toIso8601String()}',
                        style: AppTheme.tabular(
                          text.bodyMedium ?? const TextStyle(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spaceLg),

              // Last Known Location Card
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
                          Expanded(
                            child: Text(
                              'Last Known Location',
                              style: text.titleMedium,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTheme.spaceSm),
                      if (ping != null) ...[
                        SelectableText(
                          '${ping.lat.toStringAsFixed(5)}, ${ping.lng.toStringAsFixed(5)}',
                          style: AppTheme.tabular(
                            text.titleLarge ?? const TextStyle(),
                          ),
                        ),
                        const SizedBox(height: AppTheme.spaceXs),
                        SelectableText(
                          'https://maps.google.com/?q=${ping.lat},${ping.lng}',
                          style: text.bodyMedium?.copyWith(color: c.cobalt),
                        ),
                      ] else
                        Text(
                          'No location ping recorded yet.',
                          style: text.bodyMedium,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
