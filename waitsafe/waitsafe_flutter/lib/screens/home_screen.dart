// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import 'active_journey_screen.dart';
import 'contact_status_screen.dart';
import 'contacts_screen.dart';
import 'new_journey_screen.dart';
import 'settings_screen.dart';

/// Main hub screen after sign-in.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onSignOut});

  final Future<void> Function()? onSignOut;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Journey? _activeJourney;
  bool _loading = true;
  bool _demoMode = false;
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
      if (!mounted) return;
      setState(() => _activeJourney = active);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Failed to load status: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _promptWatchJourney() async {
    final idCtrl = TextEditingController();
    final journeyId = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Watch Journey Status'),
        content: TextField(
          controller: idCtrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Journey ID'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, int.tryParse(idCtrl.text.trim())),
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
    try {
      await client.emergency.trigger();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Emergency alert sent to your contacts.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Emergency alert failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WaitSafe'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsScreen(
                  demoMode: _demoMode,
                  onDemoModeChanged: (v) => setState(() => _demoMode = v),
                  onSignOut: widget.onSignOut,
                ),
              ),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Contacts will be alerted if you miss a check-in. '
                    'WaitSafe supplements emergency services.',
                  ),
                  const SizedBox(height: 20),
                  if (_error != null)
                    Text(_error!, style: const TextStyle(color: Colors.red)),
                  if (_activeJourney != null)
                    ElevatedButton.icon(
                      icon: const Icon(Icons.navigation),
                      label: Text(
                        'View Active Journey: ${_activeJourney!.destination}',
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ActiveJourneyScreen(
                            initialJourney: _activeJourney!,
                            onJourneyChanged: _loadActive,
                          ),
                        ),
                      ),
                    )
                  else
                    ElevatedButton.icon(
                      icon: const Icon(Icons.add_location_alt),
                      label: const Text('Start New Journey'),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => NewJourneyScreen(
                            demoMode: _demoMode,
                            onJourneyStarted: (j) {
                              setState(() => _activeJourney = j);
                            },
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.contacts),
                    label: const Text('Trusted Contacts'),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ContactsScreen(
                          onSignOut: widget.onSignOut,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.visibility_outlined),
                    label: const Text('Watch Journey Status'),
                    onPressed: _promptWatchJourney,
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    icon: const Icon(Icons.warning_amber_rounded),
                    label: const Text('Emergency Share'),
                    onPressed: _triggerEmergency,
                  ),
                ],
              ),
            ),
    );
  }
}
