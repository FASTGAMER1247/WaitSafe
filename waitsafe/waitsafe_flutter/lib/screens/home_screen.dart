// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'active_journey_screen.dart';
import 'contact_status_screen.dart';
import 'contacts_screen.dart';
import 'new_journey_screen.dart';
import 'settings_screen.dart';

/// Main Quiet Luxury hub screen with bottom navigation bar.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onSignOut});

  final Future<void> Function()? onSignOut;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;
  Journey? _activeJourney;
  List<Journey> _recentJourneys = [];
  bool _loading = true;
  bool _demoMode = false;
  bool _sendingEmergency = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadActive();
  }

  Future<void> _loadActive() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final active = await client.journey.getActive();
      List<Journey> recent = [];
      try {
        recent = await client.journey.listRecent(limit: 5);
      } catch (_) {
        // Non-fatal: history list can be empty on older server deploys.
      }
      if (!mounted) return;
      setState(() {
        _activeJourney = active;
        _recentJourneys = recent
            .where((j) => active == null || j.id != active.id)
            .toList();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Failed to load status: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _promptWatchJourney() async {
    HapticFeedback.lightImpact();
    final idCtrl = TextEditingController();
    final journeyId = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Watch Journey Status'),
        content: TextField(
          controller: idCtrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Journey ID',
            hintText: 'e.g. 42',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () =>
                Navigator.pop(ctx, int.tryParse(idCtrl.text.trim())),
            child: const Text('Watch'),
          ),
        ],
      ),
    );
    if (journeyId != null && mounted) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ContactStatusScreen(journeyId: journeyId),
        ),
      );
    }
  }

  Future<void> _triggerEmergency() async {
    if (_sendingEmergency) return;
    HapticFeedback.lightImpact();
    setState(() => _sendingEmergency = true);
    try {
      await client.emergency.trigger();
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Emergency alert failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _sendingEmergency = false);
    }
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tabIndex,
        children: [
          _buildHomeTab(context),
          _buildLiveMapPlaceholder(context),
          ContactsScreen(onSignOut: widget.onSignOut),
          SettingsScreen(
            demoMode: _demoMode,
            onDemoModeChanged: (v) => setState(() => _demoMode = v),
            onSignOut: widget.onSignOut,
            showBackButton: false,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) {
          HapticFeedback.lightImpact();
          setState(() => _tabIndex = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map_rounded),
            label: 'Live Map',
          ),
          NavigationDestination(
            icon: Icon(Icons.group_outlined),
            selectedIcon: Icon(Icons.group_rounded),
            label: 'Contacts',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadActive,
              child: ListView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: const EdgeInsets.all(AppTheme.spaceOuter),
                children: [
                  // Header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _greeting(),
                              style: text.headlineLarge,
                            ),
                            const SizedBox(height: AppTheme.spaceXs),
                            Text(
                              'WaitSafe',
                              style: text.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _demoMode ? c.graceTint : c.safeTint,
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusPill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.circle,
                              size: 8,
                              color: _demoMode ? c.grace : c.safe,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _demoMode ? 'Demo Mode' : 'Ready',
                              style: text.labelSmall?.copyWith(
                                color: _demoMode ? c.grace : c.safe,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceSection),

                  if (_error != null) ...[
                    Container(
                      padding: const EdgeInsets.all(AppTheme.spaceLg),
                      decoration: BoxDecoration(
                        color: c.alertTint,
                        borderRadius:
                            BorderRadius.circular(AppTheme.radiusNested),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: c.alert, size: 20),
                          const SizedBox(width: AppTheme.spaceSm),
                          Expanded(
                            child: Text(
                              _error!,
                              style: text.bodyMedium?.copyWith(color: c.alert),
                            ),
                          ),
                          TextButton(
                            onPressed: _loadActive,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceLg),
                  ],

                  // Primary Journey Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spaceOuter),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: c.cobaltTint,
                                  borderRadius: BorderRadius.circular(
                                    AppTheme.radiusButton,
                                  ),
                                ),
                                child: Icon(
                                  _activeJourney != null
                                      ? Icons.navigation_rounded
                                      : Icons.route_rounded,
                                  color: c.cobalt,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: AppTheme.spaceMd),
                              Expanded(
                                child: Text(
                                  _activeJourney != null
                                      ? 'Active Journey'
                                      : 'Start a journey',
                                  style: text.headlineMedium,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppTheme.spaceSm),
                          Text(
                            _activeJourney != null
                                ? 'Heading to ${_activeJourney!.destination}. '
                                    'State: ${_activeJourney!.state.name.toUpperCase()}.'
                                : 'Contacts will be alerted if you miss a check-in, '
                                    'even if your phone goes offline.',
                            style: text.bodyMedium,
                          ),
                          const SizedBox(height: AppTheme.spaceLg),
                          if (_activeJourney != null)
                            ElevatedButton.icon(
                              icon: const Icon(Icons.navigation_rounded),
                              label: Text(
                                'View: ${_activeJourney!.destination}',
                              ),
                              onPressed: () {
                                HapticFeedback.lightImpact();
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ActiveJourneyScreen(
                                      initialJourney: _activeJourney!,
                                      onJourneyChanged: _loadActive,
                                    ),
                                  ),
                                );
                              },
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
                                      demoMode: _demoMode,
                                      onJourneyStarted: (j) {
                                        setState(() => _activeJourney = j);
                                      },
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

                  // Emergency Share Card
                  Card(
                    color: c.alertTint,
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spaceOuter),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.warning_amber_rounded,
                                color: c.alert,
                                size: 22,
                              ),
                              const SizedBox(width: AppTheme.spaceSm),
                              Text(
                                'Emergency Share',
                                style: text.titleLarge?.copyWith(color: c.alert),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppTheme.spaceXs),
                          Text(
                            'Send an immediate location alert to your trusted contacts.',
                            style: text.bodyMedium?.copyWith(
                              color: c.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppTheme.spaceMd),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: c.alert,
                              foregroundColor: Colors.white,
                            ),
                            icon: _sendingEmergency
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.emergency_share_rounded),
                            label: Text(
                              _sendingEmergency
                                  ? 'Sending Alert…'
                                  : 'Send Emergency Alert',
                            ),
                            onPressed:
                                _sendingEmergency ? null : _triggerEmergency,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spaceSection),

                  // Quick Access
                  Text('Quick Access', style: text.labelSmall),
                  const SizedBox(height: AppTheme.spaceSm),
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                      onTap: _promptWatchJourney,
                      child: Padding(
                        padding: const EdgeInsets.all(AppTheme.spaceLg),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: c.surfaceNested,
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusButton,
                                ),
                              ),
                              child: Icon(
                                Icons.radar_rounded,
                                color: c.cobalt,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: AppTheme.spaceMd),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Watch Journey Status',
                                    style: text.titleMedium,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Stream live updates by Journey ID',
                                    style: text.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: c.textSecondary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (_recentJourneys.isNotEmpty) ...[
                    const SizedBox(height: AppTheme.spaceSection),
                    Text('Recent Journeys', style: text.labelSmall),
                    const SizedBox(height: AppTheme.spaceSm),
                    ..._recentJourneys.map((j) {
                      final (badgeColor, badgeBg) = switch (j.state) {
                        JourneyState.ARRIVED => (c.safe, c.safeTint),
                        JourneyState.ALERTED => (c.alert, c.alertTint),
                        JourneyState.GRACE || JourneyState.CHECKIN_DUE => (
                            c.grace,
                            c.graceTint,
                          ),
                        _ => (c.textSecondary, c.surfaceNested),
                      };
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppTheme.spaceSm),
                        child: Card(
                          child: InkWell(
                            borderRadius:
                                BorderRadius.circular(AppTheme.radiusCard),
                            onTap: j.id == null
                                ? null
                                : () {
                                    HapticFeedback.lightImpact();
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            ContactStatusScreen(journeyId: j.id!),
                                      ),
                                    );
                                  },
                            child: Padding(
                              padding: const EdgeInsets.all(AppTheme.spaceLg),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          j.destination,
                                          style: text.titleMedium,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          'Journey #${j.id ?? '-'}',
                                          style: AppTheme.tabular(
                                            text.bodyMedium ??
                                                const TextStyle(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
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
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                  const SizedBox(height: AppTheme.spaceSection),

                  // Honest disclaimer
                  Text(
                    'WaitSafe supplements emergency services and does not replace them. '
                    'Alerts run via periodic server check while your journey is active.',
                    textAlign: TextAlign.center,
                    style: text.bodyMedium,
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildLiveMapPlaceholder(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spaceOuter),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Live Map', style: text.headlineLarge),
            const SizedBox(height: AppTheme.spaceXs),
            Text(
              'Active journey route and last known coordinates.',
              style: text.bodyMedium,
            ),
            const SizedBox(height: AppTheme.spaceSection),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceSection),
                child: Column(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: c.cobaltTint,
                        borderRadius:
                            BorderRadius.circular(AppTheme.radiusCard),
                      ),
                      child: Icon(
                        _activeJourney != null
                            ? Icons.location_on_rounded
                            : Icons.map_outlined,
                        color: c.cobalt,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceLg),
                    Text(
                      _activeJourney != null
                          ? _activeJourney!.destination
                          : 'No active journey',
                      style: text.titleLarge,
                    ),
                    const SizedBox(height: AppTheme.spaceSm),
                    Text(
                      _activeJourney != null
                          ? 'Open your active journey to view live status and send check-ins.'
                          : 'Start a journey from Home to share periodic check-ins with your contacts.',
                      textAlign: TextAlign.center,
                      style: text.bodyMedium,
                    ),
                    const SizedBox(height: AppTheme.spaceLg),
                    if (_activeJourney != null)
                      ElevatedButton.icon(
                        icon: const Icon(Icons.navigation_rounded),
                        label: const Text('Open Active Journey'),
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ActiveJourneyScreen(
                                initialJourney: _activeJourney!,
                                onJourneyChanged: _loadActive,
                              ),
                            ),
                          );
                        },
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
                                demoMode: _demoMode,
                                onJourneyStarted: (j) {
                                  setState(() => _activeJourney = j);
                                },
                              ),
                            ),
                          );
                        },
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
