// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import 'contacts_screen.dart';

/// Form to create and start a new WaitSafe journey.
class NewJourneyScreen extends StatefulWidget {
  const NewJourneyScreen({
    super.key,
    this.demoMode = false,
    required this.onJourneyStarted,
  });

  final bool demoMode;
  final ValueChanged<Journey> onJourneyStarted;

  @override
  State<NewJourneyScreen> createState() => _NewJourneyScreenState();
}

class _NewJourneyScreenState extends State<NewJourneyScreen> {
  final _destCtrl = TextEditingController();
  List<TrustedContact> _contacts = [];
  final Set<int> _selectedIds = {};
  int _etaMinutes = 30;
  bool _loading = true;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await client.contact.list();
      if (!mounted) return;
      setState(() => _contacts = list);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Failed to load contacts: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _submit() async {
    final dest = _destCtrl.text.trim();
    if (dest.isEmpty) {
      setState(() => _error = 'Please enter a destination.');
      return;
    }
    if (_selectedIds.isEmpty) {
      setState(() => _error = 'Select at least one trusted contact.');
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final eta = DateTime.now().toUtc().add(Duration(minutes: _etaMinutes));
      final interval = widget.demoMode ? 20 : 300;
      final grace = widget.demoMode ? 10 : 60;
      final created = await client.journey.create(
        dest,
        eta,
        interval,
        grace,
        _selectedIds.toList(),
        demoMode: widget.demoMode,
      );
      final started = await client.journey.start(created.id!);
      if (!mounted) return;
      widget.onJourneyStarted(started);
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Could not start journey: $e');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  void dispose() {
    _destCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Journey')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  controller: _destCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Destination',
                    hintText: 'e.g. Central Station',
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<int>(
                  initialValue: _etaMinutes,
                  decoration: const InputDecoration(labelText: 'ETA'),
                  items: const [
                    DropdownMenuItem(value: 15, child: Text('15 minutes')),
                    DropdownMenuItem(value: 30, child: Text('30 minutes')),
                    DropdownMenuItem(value: 60, child: Text('1 hour')),
                    DropdownMenuItem(value: 120, child: Text('2 hours')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _etaMinutes = v);
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  widget.demoMode
                      ? 'Demo timings: 20s check-in, 10s grace'
                      : 'Check-in every 5 min, 1 min grace',
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Trusted Contacts',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ContactsScreen(),
                          ),
                        );
                        await _loadContacts();
                      },
                      child: const Text('Manage'),
                    ),
                  ],
                ),
                if (_contacts.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text('No contacts yet. Tap Manage to add one.'),
                  )
                else
                  ..._contacts.map(
                    (c) => CheckboxListTile(
                      title: Text(c.name),
                      subtitle: Text(c.email),
                      value: _selectedIds.contains(c.id),
                      onChanged: (checked) {
                        setState(() {
                          if (checked == true && c.id != null) {
                            _selectedIds.add(c.id!);
                          } else {
                            _selectedIds.remove(c.id);
                          }
                        });
                      },
                    ),
                  ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(_error!, style: const TextStyle(color: Colors.red)),
                ],
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _submitting ? null : _submit,
                  child: _submitting
                      ? const CircularProgressIndicator()
                      : const Text('Start Journey'),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Your contacts will be alerted if you miss a check-in.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
    );
  }
}
