// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';

/// Read-only System Status view scoped strictly to the signed-in user's data
/// plus live server connectivity (`client.ping.ping()`).
class AdminConsoleScreen extends StatefulWidget {
  const AdminConsoleScreen({super.key});

  @override
  State<AdminConsoleScreen> createState() => _AdminConsoleScreenState();
}

class _AdminConsoleScreenState extends State<AdminConsoleScreen> {
  bool _loading = true;
  String? _pingResult;
  int? _pingLatencyMs;
  bool _serverOk = false;
  List<Journey> _journeys = [];

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    setState(() => _loading = true);
    bool ok = false;
    String pingMsg = 'Unavailable';
    int? latency;
    List<Journey> recent = [];

    final sw = Stopwatch()..start();
    try {
      pingMsg = await client.ping.ping();
      sw.stop();
      latency = sw.elapsedMilliseconds;
      ok = true;
    } catch (e) {
      sw.stop();
      pingMsg = 'Error: $e';
    }

    try {
      recent = await client.journey.listRecent(limit: 50);
    } catch (_) {
      recent = [];
    }

    if (!mounted) return;
    setState(() {
      _serverOk = ok;
      _pingResult = pingMsg;
      _pingLatencyMs = latency;
      _journeys = recent;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    final activeCount = _journeys
        .where((j) =>
            j.state == JourneyState.ACTIVE ||
            j.state == JourneyState.PLANNED ||
            j.state == JourneyState.CHECKIN_DUE)
        .length;
    final graceCount =
        _journeys.where((j) => j.state == JourneyState.GRACE).length;
    final alertCount =
        _journeys.where((j) => j.state == JourneyState.ALERTED).length;
    final arrivedCount =
        _journeys.where((j) => j.state == JourneyState.ARRIVED).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('System Status'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
            onPressed: () {
              HapticFeedback.lightImpact();
              _refresh();
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: const EdgeInsets.all(AppTheme.spaceOuter),
                children: [
                  // Server connectivity card
                  Card(
                    color: _serverOk ? c.safeTint : c.alertTint,
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spaceOuter),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _serverOk
                                    ? Icons.check_circle_rounded
                                    : Icons.error_outline_rounded,
                                color: _serverOk ? c.safe : c.alert,
                              ),
                              const SizedBox(width: AppTheme.spaceSm),
                              Text(
                                _serverOk
                                    ? 'Serverpod Connected'
                                    : 'Server Unreachable',
                                style: text.titleLarge?.copyWith(
                                  color: _serverOk ? c.safe : c.alert,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppTheme.spaceSm),
                          Text(
                            _pingResult ?? '',
                            style: text.bodyMedium?.copyWith(
                              color: c.textPrimary,
                            ),
                          ),
                          if (_pingLatencyMs != null) ...[
                            const SizedBox(height: AppTheme.spaceXs),
                            Text(
                              'Latency: ${_pingLatencyMs}ms',
                              style: AppTheme.tabular(
                                text.labelSmall ?? const TextStyle(),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spaceLg),

                  // Plan B Scheduler Info
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spaceOuter),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.schedule_rounded,
                                color: c.cobalt,
                                size: 20,
                              ),
                              const SizedBox(width: AppTheme.spaceSm),
                              Text(
                                'Check-In Scheduler (Plan B)',
                                style: text.titleMedium,
                              ),
                            ],
                          ),
                          const SizedBox(height: AppTheme.spaceSm),
                          Text(
                            'Periodic DB check every 15s against nextDeadlineAt. '
                            'Alerts deliver via Email & Live Stream.',
                            style: text.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spaceSection),

                  // Scoped journey stats
                  Text('YOUR JOURNEY SUMMARY', style: text.labelSmall),
                  const SizedBox(height: AppTheme.spaceSm),
                  Row(
                    children: [
                      Expanded(
                        child: _CountCard(
                          label: 'ACTIVE',
                          count: activeCount,
                          color: c.cobalt,
                        ),
                      ),
                      const SizedBox(width: AppTheme.spaceMd),
                      Expanded(
                        child: _CountCard(
                          label: 'GRACE',
                          count: graceCount,
                          color: c.grace,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceMd),
                  Row(
                    children: [
                      Expanded(
                        child: _CountCard(
                          label: 'ALERTED',
                          count: alertCount,
                          color: c.alert,
                        ),
                      ),
                      const SizedBox(width: AppTheme.spaceMd),
                      Expanded(
                        child: _CountCard(
                          label: 'ARRIVED',
                          count: arrivedCount,
                          color: c.safe,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}

class _CountCard extends StatelessWidget {
  const _CountCard({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$count',
              style: text.displayLarge?.copyWith(color: color),
            ),
            const SizedBox(height: AppTheme.spaceXs),
            Text(label, style: text.labelSmall),
          ],
        ),
      ),
    );
  }
}
