// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import 'admin_console_screen.dart';
import 'onboarding_screen.dart';

/// Profile & Settings screen with demo mode toggle, safety disclaimer, and sign-out.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.demoMode,
    required this.onDemoModeChanged,
    this.onSignOut,
    this.showBackButton = true,
  });

  final bool demoMode;
  final ValueChanged<bool> onDemoModeChanged;
  final Future<void> Function()? onSignOut;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: showBackButton,
        title: const Text('Profile & Settings'),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(AppTheme.spaceOuter),
        children: [
          // Profile summary card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spaceLg),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: c.cobaltTint,
                      borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      color: c.cobalt,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: AppTheme.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('WaitSafe Account', style: text.titleMedium),
                        const SizedBox(height: 2),
                        Text(
                          'Alert Channel: Email & Live Stream',
                          style: text.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spaceSection),

          // Demo Mode toggle card
          Text('Safety Timing', style: text.labelSmall),
          const SizedBox(height: AppTheme.spaceSm),
          Card(
            child: SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spaceLg,
                vertical: AppTheme.spaceSm,
              ),
              activeThumbColor: c.cobalt,
              title: Text('Hackathon Demo Mode', style: text.titleMedium),
              subtitle: Text(
                'Compresses check-in to ~20s and grace to ~10s. '
                'Alerts are labelled [DEMO].',
                style: text.bodyMedium,
              ),
              value: demoMode,
              onChanged: (v) {
                HapticFeedback.lightImpact();
                onDemoModeChanged(v);
              },
            ),
          ),
          const SizedBox(height: AppTheme.spaceSection),

          // Setup & Diagnostics
          Text('Setup & Diagnostics', style: text.labelSmall),
          const SizedBox(height: AppTheme.spaceSm),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.checklist_rounded, color: c.cobalt),
                  title: Text('Setup Checklist', style: text.titleMedium),
                  subtitle: Text(
                    'Location permission, contacts, and safety notice',
                    style: text.bodyMedium,
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: c.textSecondary,
                  ),
                  onTap: () {
                    HapticFeedback.lightImpact();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const OnboardingScreen(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.monitor_heart_outlined, color: c.cobalt),
                  title: Text('System Status', style: text.titleMedium),
                  subtitle: Text(
                    'Live server ping, Plan B scheduler, and journey counts',
                    style: text.bodyMedium,
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: c.textSecondary,
                  ),
                  onTap: () {
                    HapticFeedback.lightImpact();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminConsoleScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTheme.spaceSection),

          // Honesty & Disclaimer card
          Text('Privacy & Disclaimer', style: text.labelSmall),
          const SizedBox(height: AppTheme.spaceSm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spaceLg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.shield_outlined, color: c.cobalt, size: 20),
                      const SizedBox(width: AppTheme.spaceSm),
                      Text('Honesty Notice', style: text.titleMedium),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceSm),
                  Text(
                    'Contacts will be alerted if you miss a check-in. '
                    'Check-ins are monitored via periodic server check while your journey is active.',
                    style: text.bodyMedium,
                  ),
                  const SizedBox(height: AppTheme.spaceSm),
                  Text(
                    'WaitSafe supplements emergency services and does not replace them. '
                    'Always call local emergency services in an immediate emergency.',
                    style: text.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spaceSection),

          if (onSignOut != null)
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: c.alertTint,
                foregroundColor: c.alert,
              ),
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Sign Out'),
              onPressed: () async {
                HapticFeedback.lightImpact();
                await onSignOut!();
                if (context.mounted && showBackButton) {
                  Navigator.pop(context);
                }
              },
            ),
        ],
      ),
    );
  }
}
