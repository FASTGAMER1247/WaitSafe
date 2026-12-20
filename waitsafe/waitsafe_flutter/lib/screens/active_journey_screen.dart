import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../services/location_helper.dart';
import '../theme/app_theme.dart';
import '../widgets/live_journey_map.dart';
import 'check_in_prompt_screen.dart';
import 'route_details_screen.dart';

/// Displays an active journey with check-in, arrive, cancel, emergency,
/// Alert Triggered (`ALERTED`), and Safe Arrival (`ARRIVED`) states.
class ActiveJourneyScreen extends StatefulWidget {
  const ActiveJourneyScreen({
    super.key,
    required this.initialJourney,
    required this.onJourneyChanged,
  });

  final Journey initialJourney;
  final VoidCallback onJourneyChanged;

  @override
  State<ActiveJourneyScreen> createState() => _ActiveJourneyScreenState();
}

class _ActiveJourneyScreenState extends State<ActiveJourneyScreen> {
  late Journey _journey;
  JourneyTimeline? _timeline;
  List<LocationPing> _pings = [];
  Timer? _pingTimer;
  Timer? _tickTimer;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _journey = widget.initialJourney;
    _loadTimeline();
    LocationHelper.tryPingServer(journeyId: _journey.id);
    _pingTimer = Timer.periodic(
      const Duration(seconds: 12),
      (_) async {
        await LocationHelper.tryPingServer(journeyId: _journey.id);
        await _loadTimeline();
      },
    );
    _tickTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (mounted) setState(() {});
      },
    );
  }

  @override
  void dispose() {
    _pingTimer?.cancel();
    _tickTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadTimeline() async {
    final id = _journey.id;
    if (id == null) return;
    try {
      final tl = await client.journey.getTimeline(id);
      if (!mounted) return;
      setState(() {
        _timeline = tl;
        _pings = tl.locationPings;
      });
    } catch (_) {
      // Non-fatal: summary counts are optional if backend is unreachable.
    }
  }

  Future<void> _runAction(Future<Journey> Function() action) async {
    HapticFeedback.lightImpact();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final updated = await action();
      if (!mounted) return;
      setState(() => _journey = updated);
      widget.onJourneyChanged();
      if (updated.state == JourneyState.ALERTED ||
          updated.state == JourneyState.ARRIVED) {
        await _loadTimeline();
      }
      if (!mounted) return;
      if (updated.state == JourneyState.CANCELLED) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _triggerEmergency() async {
    HapticFeedback.lightImpact();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final pos = await LocationHelper.tryGetCurrentPosition();
      await client.emergency.trigger(
        lat: pos?.latitude,
        lng: pos?.longitude,
        accuracyMeters: pos?.accuracy,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: context.wsColors.alertTint,
          content: Text(
            'Emergency alert sent to your contacts.',
            style: TextStyle(color: context.wsColors.alert),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Emergency alert failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _formatCountdown(DateTime? target) {
    if (target == null) return '--:--';
    final diff = target.toUtc().difference(DateTime.now().toUtc());
    if (diff.isNegative) return '00:00';
    final mins = diff.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = diff.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (diff.inHours > 0) {
      return '${diff.inHours}:$mins:$secs';
    }
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    if (_journey.state == JourneyState.CHECKIN_DUE ||
        _journey.state == JourneyState.GRACE) {
      return CheckInPromptScreen(
        destination: _journey.destination,
        deadline: _journey.nextDeadlineAt,
        isSubmitting: _busy,
        onConfirmSafe: () => _runAction(
          () => client.journey.confirmSafe(_journey.id!),
        ),
        onArrived: () => _runAction(
          () => client.journey.arrive(_journey.id!),
        ),
      );
    }

    if (_journey.state == JourneyState.ARRIVED) {
      return _buildSafeArrivalView(context);
    }

    if (_journey.state == JourneyState.ALERTED) {
      return _buildAlertTriggeredView(context);
    }

    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Journey #${_journey.id ?? '-'}')),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(AppTheme.spaceOuter),
        children: [
          if (_journey.demoMode) ...[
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
                      'DEMO MODE — compressed timings, not a live emergency.',
                      style: text.labelMedium?.copyWith(color: c.grace),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),
          ],

          // Semantic state hero card
          Card(
            color: c.cobaltTint,
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spaceSection),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: c.cobalt,
                      borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                    ),
                    child: Text(
                      _journey.state.name.toUpperCase(),
                      style: text.labelSmall?.copyWith(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spaceMd),
                  Text(_journey.destination, style: text.headlineLarge),
                  const SizedBox(height: AppTheme.spaceLg),
                  Text('NEXT CHECK-IN DUE', style: text.labelSmall),
                  const SizedBox(height: AppTheme.spaceXs),
                  Text(
                    _formatCountdown(_journey.nextDeadlineAt),
                    style: text.displayLarge?.copyWith(color: c.cobaltDeep),
                  ),
                  const SizedBox(height: AppTheme.spaceSm),
                  Text(
                    'Monitored via periodic server check.',
                    style: text.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spaceLg),

          // Live breadcrumb map
          LiveJourneyMap(
            pings: _pings,
            accentColor: c.cobalt,
            height: 220,
          ),
          const SizedBox(height: AppTheme.spaceLg),

          // Honest safety note
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spaceLg),
              child: Row(
                children: [
                  Icon(Icons.shield_outlined, color: c.cobalt, size: 20),
                  const SizedBox(width: AppTheme.spaceSm),
                  Expanded(
                    child: Text(
                      'Contacts will be alerted if you miss a check-in. '
                      'WaitSafe supplements emergency services.',
                      style: text.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (_error != null) ...[
            const SizedBox(height: AppTheme.spaceMd),
            Container(
              padding: const EdgeInsets.all(AppTheme.spaceMd),
              decoration: BoxDecoration(
                color: c.alertTint,
                borderRadius: BorderRadius.circular(AppTheme.radiusNested),
              ),
              child: Text(
                _error!,
                style: text.bodyMedium?.copyWith(color: c.alert),
              ),
            ),
          ],

          const SizedBox(height: AppTheme.spaceSection),
          ElevatedButton.icon(
            icon: const Icon(Icons.verified_user_rounded),
            label: const Text("I'm safe"),
            onPressed: _busy
                ? null
                : () => _runAction(
                      () => client.journey.confirmSafe(_journey.id!),
                    ),
          ),
          const SizedBox(height: AppTheme.spaceMd),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: c.safe,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.flag_rounded),
            label: const Text("I've arrived safely"),
            onPressed: _busy
                ? null
                : () => _runAction(() => client.journey.arrive(_journey.id!)),
          ),
          const SizedBox(height: AppTheme.spaceMd),
          if (_journey.id != null) ...[
            OutlinedButton.icon(
              icon: const Icon(Icons.timeline_rounded),
              label: const Text('View Route Details'),
              onPressed: () {
                HapticFeedback.lightImpact();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RouteDetailsScreen(journeyId: _journey.id!),
                  ),
                );
              },
            ),
            const SizedBox(height: AppTheme.spaceMd),
          ],
          OutlinedButton(
            onPressed: _busy
                ? null
                : () => _runAction(() => client.journey.cancel(_journey.id!)),
            child: const Text('Cancel Journey'),
          ),
          const SizedBox(height: AppTheme.spaceMd),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: c.alertTint,
              foregroundColor: c.alert,
            ),
            icon: const Icon(Icons.warning_amber_rounded),
            label: const Text('Emergency Share'),
            onPressed: _busy ? null : _triggerEmergency,
          ),
        ],
      ),
    );
  }

  Widget _buildAlertTriggeredView(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: c.alertTint,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.spaceOuter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(
                Icons.warning_amber_rounded,
                size: 64,
                color: c.alert,
              ),
              const SizedBox(height: AppTheme.spaceLg),
              Text(
                'ALERT DISPATCHED',
                textAlign: TextAlign.center,
                style: text.labelSmall?.copyWith(color: c.alert),
              ),
              const SizedBox(height: AppTheme.spaceXs),
              Text(
                'Trusted Contacts Alerted',
                textAlign: TextAlign.center,
                style: text.headlineLarge?.copyWith(color: c.alert),
              ),
              const SizedBox(height: AppTheme.spaceSm),
              Text(
                'Your check-in grace window expired for ${_journey.destination}. '
                'Your contacts were sent an alert via Email & Live Stream.',
                textAlign: TextAlign.center,
                style: text.bodyLarge?.copyWith(color: c.textPrimary),
              ),
              const SizedBox(height: AppTheme.spaceSection),
              if (_timeline != null) ...[
                Card(
                  color: c.surfaceContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spaceLg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ALERT DELIVERY LOG', style: text.labelSmall),
                        const SizedBox(height: AppTheme.spaceSm),
                        if (_timeline!.alertEvents.isEmpty)
                          Text(
                            'No alert events recorded yet.',
                            style: text.bodyMedium,
                          )
                        else
                          ..._timeline!.alertEvents.take(3).map(
                                (e) => Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: AppTheme.spaceXs,
                                  ),
                                  child: Text(
                                    '${e.type.toUpperCase()} · ${e.status} · '
                                    '${e.sentAt.toUtc().toIso8601String()}',
                                    style: AppTheme.tabular(
                                      text.bodyMedium ?? const TextStyle(),
                                    ),
                                  ),
                                ),
                              ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.spaceMd),
              ],
              if (_error != null) ...[
                Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: text.bodyMedium?.copyWith(color: c.alert),
                ),
                const SizedBox(height: AppTheme.spaceMd),
              ],
              const Spacer(),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: c.safe,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.check_circle_rounded),
                label: const Text("I'm Safe — Cancel Alert"),
                onPressed: _busy
                    ? null
                    : () => _runAction(
                          () => client.journey.confirmSafe(_journey.id!),
                        ),
              ),
              const SizedBox(height: AppTheme.spaceMd),
              OutlinedButton.icon(
                icon: const Icon(Icons.flag_rounded),
                label: const Text("I've arrived safely"),
                onPressed: _busy
                    ? null
                    : () => _runAction(
                          () => client.journey.arrive(_journey.id!),
                        ),
              ),
              const SizedBox(height: AppTheme.spaceLg),
              Text(
                'WaitSafe supplements emergency services and does not replace them. '
                'Call local emergency services in an immediate emergency.',
                textAlign: TextAlign.center,
                style: text.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSafeArrivalView(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: c.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.spaceOuter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: c.safeTint,
                    borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  ),
                  child: Icon(
                    Icons.check_circle_rounded,
                    size: 48,
                    color: c.safe,
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spaceLg),
              Text(
                'JOURNEY RESOLVED',
                textAlign: TextAlign.center,
                style: text.labelSmall?.copyWith(color: c.safe),
              ),
              const SizedBox(height: AppTheme.spaceXs),
              Text(
                'Arrived Safely',
                textAlign: TextAlign.center,
                style: text.headlineLarge,
              ),
              const SizedBox(height: AppTheme.spaceSm),
              Text(
                '${_journey.destination} · Periodic server checks closed.',
                textAlign: TextAlign.center,
                style: text.bodyLarge?.copyWith(color: c.textSecondary),
              ),
              if (_timeline != null) ...[
                const SizedBox(height: AppTheme.spaceSection),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spaceLg),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _StatTile(
                          label: 'CHECK-INS',
                          value: '${_timeline!.checkIns.length}',
                        ),
                        _StatTile(
                          label: 'PINGS',
                          value: '${_timeline!.locationPings.length}',
                        ),
                        _StatTile(
                          label: 'ALERTS',
                          value: '${_timeline!.alertEvents.length}',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: c.safe,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  Navigator.pop(context);
                },
                child: const Text('Done — Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          value,
          style: AppTheme.tabular(text.headlineMedium ?? const TextStyle()),
        ),
        const SizedBox(height: 2),
        Text(label, style: text.labelSmall),
      ],
    );
  }
}
