// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Settings screen with demo mode toggle, safety disclaimer, and sign-out.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.demoMode,
    required this.onDemoModeChanged,
    this.onSignOut,
  });

  final bool demoMode;
  final ValueChanged<bool> onDemoModeChanged;
  final Future<void> Function()? onSignOut;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Demo Mode'),
            subtitle: const Text('Compressed timings (~20s check-in, ~10s grace)'),
            value: demoMode,
            onChanged: onDemoModeChanged,
          ),
          const Divider(height: 32),
          Text('Safety Notice', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          const Text(
            'Contacts will be alerted if you miss a check-in. '
            'WaitSafe supplements emergency services and does not replace them. '
            'Always call local emergency services in an immediate emergency.',
          ),
          const Divider(height: 32),
          if (onSignOut != null)
            OutlinedButton.icon(
              icon: const Icon(Icons.logout),
              label: const Text('Sign out'),
              onPressed: () async {
                await onSignOut!();
                if (context.mounted) Navigator.pop(context);
              },
            ),
        ],
      ),
    );
  }
}
