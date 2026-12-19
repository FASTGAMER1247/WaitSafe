// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';

/// Detailed journey overview & chronological timeline powered by
/// `client.journey.getTimeline(journeyId)`.
class RouteDetailsScreen extends StatefulWidget {
  const RouteDetailsScreen({super.key, required this.journeyId});

  final int journeyId;

  @override
  State<RouteDetailsScreen> createState() => _RouteDetailsScreenState();
}

class _TimelineEntry {
  _TimelineEntry({
    required this.timestamp,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.bg,
  });

  final DateTime timestamp;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color bg;
}

class _RouteDetailsScreenState extends State<RouteDetailsScreen> {
  JourneyTimeline? _timeline;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final tl = await client.journey.getTimeline(widget.journeyId);
      if (!mounted) return;
      setState(() => _timeline = tl);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Failed to load route details: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String _formatDuration(Journey j) {
    final start = j.startedAt ?? j.createdAt;
    final end = j.endedAt ?? DateTime.now().toUtc();
    final diff = end.toUtc().difference(start.toUtc());
    if (diff.inMinutes < 1) return '${diff.inSeconds}s';
    if (diff.inHours < 1) return '${diff.inMinutes} min';
    return '${diff.inHours}h ${diff.inMinutes.remainder(60)}m';
  }

  String _fmtUtc(DateTime dt) {
    final u = dt.toUtc();
    final hh = u.hour.toString().padLeft(2, '0');
    final mm = u.minute.toString().padLeft(2, '0');
    final ss = u.second.toString().padLeft(2, '0');
    return '$hh:$mm:$ss UTC';
  }

  List<_TimelineEntry> _buildEntries(
    BuildContext context,
    JourneyTimeline tl,
  ) {
    final c = context.wsColors;
    final entries = <_TimelineEntry>[];

    for (final ci in tl.checkIns) {
      entries.add(
        _TimelineEntry(
          timestamp: ci.confirmedAt ?? ci.deadlineAt,
          title: 'Check-In · ${ci.status.toUpperCase()}',
          subtitle: ci.confirmedAt != null
              ? 'Confirmed at ${_fmtUtc(ci.confirmedAt!)}'
              : 'Deadline ${_fmtUtc(ci.deadlineAt)}',
          icon: Icons.verified_user_rounded,
          color: c.safe,
          bg: c.safeTint,
        ),
      );
    }
    for (final ping in tl.locationPings) {
      entries.add(
        _TimelineEntry(
          timestamp: ping.recordedAt,
          title: 'Location Ping',
          subtitle:
              '${ping.lat.toStringAsFixed(5)}, ${ping.lng.toStringAsFixed(5)}',
          icon: Icons.location_on_rounded,
          color: c.cobalt,
          bg: c.cobaltTint,
        ),
      );
    }
    for (final ev in tl.alertEvents) {
      entries.add(
        _TimelineEntry(
          timestamp: ev.sentAt,
          title: 'Alert · ${ev.type.toUpperCase()}',
          subtitle: 'Status: ${ev.status} · Email & Live Stream',
          icon: Icons.warning_amber_rounded,
          color: c.alert,
          bg: c.alertTint,
        ),
      );
    }

    entries.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return entries;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Journey #${widget.journeyId}')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spaceOuter),
                    child: Card(
                      color: c.alertTint,
                      child: Padding(
                        padding: const EdgeInsets.all(AppTheme.spaceOuter),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _error!,
                              style: text.bodyMedium?.copyWith(color: c.alert),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppTheme.spaceMd),
                            ElevatedButton(
                              onPressed: _load,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _load,
                  child: Builder(
                    builder: (context) {
                      final tl = _timeline!;
                      final j = tl.journey;
                      final entries = _buildEntries(context, tl);
                      final (badgeColor, badgeBg) = switch (j.state) {
                        JourneyState.ARRIVED => (c.safe, c.safeTint),
                        JourneyState.ALERTED => (c.alert, c.alertTint),
                        JourneyState.GRACE || JourneyState.CHECKIN_DUE => (
                            c.grace,
                            c.graceTint,
                          ),
                        _ => (c.cobalt, c.cobaltTint),
                      };

                      return ListView(
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        padding: const EdgeInsets.all(AppTheme.spaceOuter),
                        children: [
                          // Summary Card
                          Card(
                            child: Padding(
                              padding:
                                  const EdgeInsets.all(AppTheme.spaceOuter),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: badgeBg,
                                          borderRadius: BorderRadius.circular(
                                            AppTheme.radiusPill,
                                          ),
                                        ),
                                        child: Text(
                                          j.state.name.toUpperCase(),
                                          style: text.labelSmall?.copyWith(
                                            color: badgeColor,
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        'Periodic server check',
                                        style: text.bodyMedium,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: AppTheme.spaceMd),
                                  Text(j.destination, style: text.headlineLarge),
                                  const SizedBox(height: AppTheme.spaceLg),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      _SummaryMetric(
                                        label: 'DURATION',
                                        value: _formatDuration(j),
                                      ),
                                      _SummaryMetric(
                                        label: 'CHECK-INS',
                                        value: '${tl.checkIns.length}',
                                      ),
                                      _SummaryMetric(
                                        label: 'PINGS',
                                        value: '${tl.locationPings.length}',
                                      ),
                                      _SummaryMetric(
                                        label: 'ALERTS',
                                        value: '${tl.alertEvents.length}',
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: AppTheme.spaceSection),

                          Text(
                            'CHECK-IN & PING TIMELINE',
                            style: text.labelSmall,
                          ),
                          const SizedBox(height: AppTheme.spaceSm),
                          if (entries.isEmpty)
                            Card(
                              child: Padding(
                                padding:
                                    const EdgeInsets.all(AppTheme.spaceOuter),
                                child: Text(
                                  'No check-in, ping, or alert events recorded yet.',
                                  style: text.bodyMedium,
                                ),
                              ),
                            )
                          else
                            ...entries.map(
                              (e) => Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppTheme.spaceSm,
                                ),
                                child: Card(
                                  child: Padding(
                                    padding:
                                        const EdgeInsets.all(AppTheme.spaceLg),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 38,
                                          height: 38,
                                          decoration: BoxDecoration(
                                            color: e.bg,
                                            borderRadius: BorderRadius.circular(
                                              AppTheme.radiusButton,
                                            ),
                                          ),
                                          child: Icon(
                                            e.icon,
                                            color: e.color,
                                            size: 18,
                                          ),
                                        ),
                                        const SizedBox(width: AppTheme.spaceMd),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                e.title,
                                                style: text.titleMedium,
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                e.subtitle,
                                                style: AppTheme.tabular(
                                                  text.bodyMedium ??
                                                      const TextStyle(),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          _fmtUtc(e.timestamp),
                                          style: AppTheme.tabular(
                                            text.labelSmall ??
                                                const TextStyle(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: AppTheme.tabular(text.titleLarge ?? const TextStyle()),
        ),
        const SizedBox(height: 2),
        Text(label, style: text.labelSmall?.copyWith(fontSize: 10)),
      ],
    );
  }
}
