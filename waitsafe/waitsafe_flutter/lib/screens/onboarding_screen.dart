// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../client.dart';
import '../services/location_helper.dart';
import '../theme/app_theme.dart';
import 'contacts_screen.dart';

/// 3-step safety setup checklist (location permission, first trusted contact,
/// and honest Plan B safety notice).
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool _loading = true;
  bool _locationReady = false;
  int _contactCount = 0;
  bool _acknowledged = false;

  @override
  void initState() {
    super.initState();
    _refreshStatus();
  }

  Future<void> _refreshStatus() async {
    setState(() => _loading = true);
    bool locOk = false;
    int contacts = 0;
    try {
      final pos = await LocationHelper.tryGetCurrentPosition();
      locOk = pos != null;
    } catch (_) {
      locOk = false;
    }
    try {
      final list = await client.contact.list();
      contacts = list.length;
    } catch (_) {
      contacts = 0;
    }
    if (!mounted) return;
    setState(() {
      _locationReady = locOk;
      _contactCount = contacts;
      _loading = false;
    });
  }

  Future<void> _checkLocation() async {
    HapticFeedback.lightImpact();
    final pos = await LocationHelper.tryGetCurrentPosition();
    if (!mounted) return;
    setState(() => _locationReady = pos != null);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          pos != null
              ? 'Location access granted.'
              : 'Location unavailable or denied. Alerts still fire without GPS.',
        ),
      ),
    );
  }

  Future<void> _openContacts() async {
    HapticFeedback.lightImpact();
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ContactsScreen()),
    );
    await _refreshStatus();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Setup Checklist')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(AppTheme.spaceOuter),
              children: [
                Text('How Check-In Alerts Work', style: text.headlineLarge),
                const SizedBox(height: AppTheme.spaceSm),
                Text(
                  'Your trusted contacts are alerted only if you miss a '
                  'scheduled check-in and its grace window.',
                  style: text.bodyLarge?.copyWith(color: c.textSecondary),
                ),
                const SizedBox(height: AppTheme.spaceSection),

                // Step 1: Location
                _ChecklistCard(
                  icon: Icons.location_on_rounded,
                  title: 'Location Pings',
                  subtitle: _locationReady
                      ? 'Foreground GPS granted. Shares last coordinates if alerted.'
                      : 'Optional. Tap to check or allow foreground location.',
                  badge: _locationReady ? 'GRANTED' : 'CHECK',
                  ready: _locationReady,
                  onTap: _checkLocation,
                ),
                const SizedBox(height: AppTheme.spaceMd),

                // Step 2: Trusted Contact
                _ChecklistCard(
                  icon: Icons.group_rounded,
                  title: 'Trusted Contact',
                  subtitle: _contactCount > 0
                      ? '$_contactCount saved · Alerts via Email & Live Stream.'
                      : 'Add at least one person to alert if you miss a check-in.',
                  badge: _contactCount > 0 ? 'READY' : 'ADD',
                  ready: _contactCount > 0,
                  onTap: _openContacts,
                ),
                const SizedBox(height: AppTheme.spaceMd),

                // Step 3: Honest Notice
                Card(
                  child: CheckboxListTile(
                    contentPadding: const EdgeInsets.all(AppTheme.spaceLg),
                    activeColor: c.cobalt,
                    value: _acknowledged,
                    onChanged: (v) {
                      HapticFeedback.lightImpact();
                      setState(() => _acknowledged = v ?? false);
                    },
                    title: Text('Honest Safety Notice', style: text.titleMedium),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        'Contacts will be alerted if you miss a check-in. '
                        'Check-ins are monitored via periodic server check. '
                        'WaitSafe supplements emergency services and does not replace them.',
                        style: text.bodyMedium,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.spaceSection),

                ElevatedButton(
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    Navigator.pop(context);
                  },
                  child: const Text('Continue to WaitSafe'),
                ),
              ],
            ),
    );
  }
}

class _ChecklistCard extends StatelessWidget {
  const _ChecklistCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.ready,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String badge;
  final bool ready;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.spaceLg),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: ready ? c.safeTint : c.cobaltTint,
                  borderRadius: BorderRadius.circular(AppTheme.radiusButton),
                ),
                child: Icon(
                  icon,
                  color: ready ? c.safe : c.cobalt,
                  size: 22,
                ),
              ),
              const SizedBox(width: AppTheme.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: text.titleMedium),
                    const SizedBox(height: 2),
                    Text(subtitle, style: text.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(width: AppTheme.spaceSm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: ready ? c.safeTint : c.surfaceNested,
                  borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                ),
                child: Text(
                  badge,
                  style: text.labelSmall?.copyWith(
                    color: ready ? c.safe : c.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
