// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';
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
  int _intervalMinutes = 15;
  int _graceMinutes = 5;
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
    HapticFeedback.lightImpact();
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
      final interval = widget.demoMode ? 20 : _intervalMinutes * 60;
      final grace = widget.demoMode ? 10 : _graceMinutes * 60;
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

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  @override
  void dispose() {
    _destCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('New Journey')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(AppTheme.spaceOuter),
              children: [
                if (widget.demoMode) ...[
                  Container(
                    padding: const EdgeInsets.all(AppTheme.spaceLg),
                    decoration: BoxDecoration(
                      color: c.graceTint,
                      borderRadius:
                          BorderRadius.circular(AppTheme.radiusNested),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.science_outlined, color: c.grace, size: 20),
                        const SizedBox(width: AppTheme.spaceSm),
                        Expanded(
                          child: Text(
                            'Demo Mode: 20s check-in, 10s grace. Alerts labelled [DEMO].',
                            style: text.bodyMedium?.copyWith(color: c.grace),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTheme.spaceLg),
                ],

                // Destination & ETA card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spaceOuter),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Destination', style: text.labelSmall),
                        const SizedBox(height: AppTheme.spaceSm),
                        TextField(
                          controller: _destCtrl,
                          textInputAction: TextInputAction.done,
                          decoration: const InputDecoration(
                            hintText: 'e.g. North Campus Hostel',
                            prefixIcon: Icon(Icons.location_on_outlined),
                          ),
                        ),
                        const SizedBox(height: AppTheme.spaceLg),
                        Text('Expected Arrival (ETA)', style: text.labelSmall),
                        const SizedBox(height: AppTheme.spaceSm),
                        Wrap(
                          spacing: AppTheme.spaceSm,
                          runSpacing: AppTheme.spaceSm,
                          children: [15, 30, 60, 120].map((m) {
                            final selected = _etaMinutes == m;
                            final label = m < 60 ? '$m min' : '${m ~/ 60} hr';
                            return _ChoicePill(
                              label: label,
                              selected: selected,
                              onTap: () {
                                HapticFeedback.lightImpact();
                                setState(() => _etaMinutes = m);
                              },
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.spaceLg),

                // Timing card (Periodic server check)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spaceOuter),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Check-in Interval',
                                style: text.labelSmall,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: c.cobaltTint,
                                borderRadius:
                                    BorderRadius.circular(AppTheme.radiusPill),
                              ),
                              child: Text(
                                'Periodic server check',
                                style: text.labelSmall?.copyWith(
                                  color: c.cobalt,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTheme.spaceSm),
                        if (widget.demoMode)
                          Text(
                            'Fixed at 20s check-in · 10s grace in Demo Mode.',
                            style: AppTheme.tabular(
                              text.bodyMedium ?? const TextStyle(),
                            ),
                          )
                        else ...[
                          Wrap(
                            spacing: AppTheme.spaceSm,
                            runSpacing: AppTheme.spaceSm,
                            children: [10, 15, 30].map((m) {
                              return _ChoicePill(
                                label: '$m min',
                                selected: _intervalMinutes == m,
                                onTap: () {
                                  HapticFeedback.lightImpact();
                                  setState(() => _intervalMinutes = m);
                                },
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: AppTheme.spaceLg),
                          Text('Grace Window', style: text.labelSmall),
                          const SizedBox(height: AppTheme.spaceSm),
                          Wrap(
                            spacing: AppTheme.spaceSm,
                            runSpacing: AppTheme.spaceSm,
                            children: [2, 5, 10].map((m) {
                              return _ChoicePill(
                                label: '$m min',
                                selected: _graceMinutes == m,
                                onTap: () {
                                  HapticFeedback.lightImpact();
                                  setState(() => _graceMinutes = m);
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.spaceLg),

                // Alert Recipients card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spaceOuter),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Alert Recipients (${_selectedIds.length} selected)',
                              style: text.labelSmall,
                            ),
                            TextButton(
                              onPressed: () async {
                                HapticFeedback.lightImpact();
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
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: AppTheme.spaceSm,
                            ),
                            child: Text(
                              'No trusted contacts yet. Tap Manage to add one.',
                              style: text.bodyMedium,
                            ),
                          )
                        else
                          Wrap(
                            spacing: AppTheme.spaceSm,
                            runSpacing: AppTheme.spaceSm,
                            children: _contacts.map((contact) {
                              final id = contact.id;
                              final selected =
                                  id != null && _selectedIds.contains(id);
                              return InkWell(
                                borderRadius:
                                    BorderRadius.circular(AppTheme.radiusPill),
                                onTap: id == null
                                    ? null
                                    : () {
                                        HapticFeedback.lightImpact();
                                        setState(() {
                                          if (selected) {
                                            _selectedIds.remove(id);
                                          } else {
                                            _selectedIds.add(id);
                                          }
                                        });
                                      },
                                child: AnimatedContainer(
                                  duration: AppTheme.stateChangeDuration,
                                  curve: AppTheme.easeOutQuint,
                                  padding: const EdgeInsets.fromLTRB(
                                    6,
                                    6,
                                    14,
                                    6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? c.cobaltTint
                                        : c.surfaceNested,
                                    borderRadius: BorderRadius.circular(
                                      AppTheme.radiusPill,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CircleAvatar(
                                        radius: 14,
                                        backgroundColor: selected
                                            ? c.cobalt
                                            : c.surfaceContainer,
                                        child: Text(
                                          _initials(contact.name),
                                          style: text.labelSmall?.copyWith(
                                            color: selected
                                                ? Colors.white
                                                : c.textPrimary,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: AppTheme.spaceSm),
                                      Text(
                                        contact.name,
                                        style: text.labelMedium?.copyWith(
                                          color: selected
                                              ? c.cobaltDeep
                                              : c.textPrimary,
                                          fontWeight: selected
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                        ),
                                      ),
                                      if (selected) ...[
                                        const SizedBox(width: 6),
                                        Icon(
                                          Icons.check_circle_rounded,
                                          size: 16,
                                          color: c.cobalt,
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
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
                      borderRadius:
                          BorderRadius.circular(AppTheme.radiusNested),
                    ),
                    child: Text(
                      _error!,
                      style: text.bodyMedium?.copyWith(color: c.alert),
                    ),
                  ),
                ],
                const SizedBox(height: AppTheme.spaceSection),
                Text(
                  'Contacts will be alerted if you miss a check-in. '
                  'WaitSafe supplements emergency services and does not replace them.',
                  textAlign: TextAlign.center,
                  style: text.bodyMedium,
                ),
                const SizedBox(height: AppTheme.spaceMd),
                ElevatedButton.icon(
                  icon: _submitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.play_arrow_rounded),
                  label: Text(_submitting ? 'Starting…' : 'Start Journey'),
                  onPressed: _submitting ? null : _submit,
                ),
              ],
            ),
    );
  }
}

class _ChoicePill extends StatelessWidget {
  const _ChoicePill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radiusPill),
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppTheme.stateChangeDuration,
        curve: AppTheme.easeOutQuint,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? c.cobalt : c.surfaceNested,
          borderRadius: BorderRadius.circular(AppTheme.radiusPill),
        ),
        child: Text(
          label,
          style: AppTheme.tabular(
            text.labelMedium!.copyWith(
              color: selected ? Colors.white : c.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
