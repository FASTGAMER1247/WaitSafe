import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';

/// Live contact status view streaming updates from `StatusEndpoint.watch` (F4).
class ContactStatusScreen extends StatefulWidget {
  const ContactStatusScreen({super.key, required this.journeyId});

  final int journeyId;

  @override
  State<ContactStatusScreen> createState() => _ContactStatusScreenState();
}

class _ContactStatusScreenState extends State<ContactStatusScreen> {
  LocationPing? _latestPing;
  Timer? _tickTimer;

  @override
  void initState() {
    super.initState();
    _loadLatestLocation();
    _tickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tickTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadLatestLocation() async {
    try {
      final ping = await client.status.getLatestLocation(widget.journeyId);
      if (!mounted) return;
      setState(() => _latestPing = ping);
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
      appBar: AppBar(title: Text('Journey #${widget.journeyId}')),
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
                        'Last updated: ${journey.updatedAt.toUtc().toIso8601String()}',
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
                          IconButton(
                            icon: const Icon(Icons.refresh_rounded, size: 20),
                            tooltip: 'Refresh location',
                            onPressed: () {
                              HapticFeedback.lightImpact();
                              _loadLatestLocation();
                            },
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
