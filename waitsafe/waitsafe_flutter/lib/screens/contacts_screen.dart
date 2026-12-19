// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'contact_status_screen.dart';

/// Trusted Contacts screen with initials avatar cards, Email & Live Stream
/// channel badges, and a borderless bottom sheet to add a contact.
class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key, this.onSignOut});

  final Future<void> Function()? onSignOut;

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  List<TrustedContact> _contacts = [];
  List<Journey> _watchingJourneys = [];
  bool _loading = true;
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
      final contacts = await client.contact.list();
      List<Journey> watching = [];
      try {
        watching = await client.status.listWatchingJourneys();
      } catch (_) {
        // Non-fatal: older deploys may not expose listWatchingJourneys.
      }
      if (!mounted) return;
      setState(() {
        _contacts = contacts;
        _watchingJourneys = watching;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Failed to load contacts: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _showAddSheet() async {
    HapticFeedback.lightImpact();
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    String? sheetError;
    bool saving = false;

    final added = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.wsColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusCard),
        ),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final c = ctx.wsColors;
          final text = Theme.of(ctx).textTheme;
          return Padding(
            padding: EdgeInsets.fromLTRB(
              AppTheme.spaceOuter,
              AppTheme.spaceOuter,
              AppTheme.spaceOuter,
              MediaQuery.of(ctx).viewInsets.bottom + AppTheme.spaceOuter,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Add Trusted Contact', style: text.headlineMedium),
                const SizedBox(height: AppTheme.spaceXs),
                Text(
                  'Contacts will be alerted via Email & Live Stream if you miss a check-in.',
                  style: text.bodyMedium,
                ),
                const SizedBox(height: AppTheme.spaceLg),
                TextField(
                  controller: nameCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    hintText: 'e.g. Priya Sharma',
                  ),
                ),
                const SizedBox(height: AppTheme.spaceMd),
                TextField(
                  controller: emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'priya@example.com',
                  ),
                ),
                const SizedBox(height: AppTheme.spaceMd),
                TextField(
                  controller: phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone (optional)',
                    hintText: '+91 98765 43210',
                  ),
                ),
                if (sheetError != null) ...[
                  const SizedBox(height: AppTheme.spaceMd),
                  Text(
                    sheetError!,
                    style: text.bodyMedium?.copyWith(color: c.alert),
                  ),
                ],
                const SizedBox(height: AppTheme.spaceLg),
                ElevatedButton(
                  onPressed: saving
                      ? null
                      : () async {
                          HapticFeedback.lightImpact();
                          setSheetState(() {
                            saving = true;
                            sheetError = null;
                          });
                          try {
                            await client.contact.add(
                              nameCtrl.text,
                              emailCtrl.text,
                              phone: phoneCtrl.text.trim().isEmpty
                                  ? null
                                  : phoneCtrl.text.trim(),
                            );
                            if (ctx.mounted) Navigator.pop(ctx, true);
                          } catch (e) {
                            setSheetState(() {
                              saving = false;
                              sheetError = '$e';
                            });
                          }
                        },
                  child: saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Add Contact'),
                ),
              ],
            ),
          );
        },
      ),
    );

    if (added == true) {
      await _loadContacts();
    }
  }

  Future<void> _removeContact(TrustedContact contact) async {
    HapticFeedback.lightImpact();
    try {
      await client.contact.remove(contact.id!);
      await _loadContacts();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to remove contact: $e')),
      );
    }
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trusted Contacts'),
        actions: [
          if (widget.onSignOut != null)
            IconButton(
              icon: const Icon(Icons.logout_rounded),
              tooltip: 'Sign out',
              onPressed: widget.onSignOut,
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spaceOuter),
                    child: Card(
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
                              onPressed: _loadContacts,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadContacts,
                  child: ListView(
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    padding: const EdgeInsets.all(AppTheme.spaceOuter),
                    children: [
                      if (_watchingJourneys.isNotEmpty) ...[
                        Text(
                          'WATCH YOUR CONTACTS (${_watchingJourneys.length})',
                          style: text.labelSmall,
                        ),
                        const SizedBox(height: AppTheme.spaceSm),
                        ..._watchingJourneys.map((j) {
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppTheme.spaceMd,
                            ),
                            child: Card(
                              color: c.cobaltTint,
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
                                            builder: (_) => ContactStatusScreen(
                                              journeyId: j.id!,
                                            ),
                                          ),
                                        );
                                      },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.all(AppTheme.spaceLg),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.radar_rounded,
                                        color: c.cobalt,
                                      ),
                                      const SizedBox(width: AppTheme.spaceMd),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              j.destination,
                                              style: text.titleMedium?.copyWith(
                                                color: c.cobaltDeep,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              'LIVE · #${j.id} · ${j.state.name.toUpperCase()}',
                                              style: AppTheme.tabular(
                                                text.labelSmall?.copyWith(
                                                      color: c.cobalt,
                                                    ) ??
                                                    const TextStyle(),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        Icons.chevron_right_rounded,
                                        color: c.cobalt,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                        const SizedBox(height: AppTheme.spaceMd),
                      ],
                      Text(
                        '${_contacts.length} SAVED',
                        style: text.labelSmall,
                      ),
                      const SizedBox(height: AppTheme.spaceSm),
                      if (_contacts.isEmpty)
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppTheme.spaceSection),
                            child: Column(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: c.cobaltTint,
                                    borderRadius: BorderRadius.circular(
                                      AppTheme.radiusPill,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.group_outlined,
                                    color: c.cobalt,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(height: AppTheme.spaceMd),
                                Text(
                                  'No trusted contacts yet',
                                  style: text.titleLarge,
                                ),
                                const SizedBox(height: AppTheme.spaceXs),
                                Text(
                                  'Add someone who should be alerted if you miss a check-in.',
                                  textAlign: TextAlign.center,
                                  style: text.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        ..._contacts.map((contact) {
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppTheme.spaceMd,
                            ),
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.all(AppTheme.spaceLg),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 22,
                                      backgroundColor: c.cobaltTint,
                                      child: Text(
                                        _initials(contact.name),
                                        style: text.titleMedium?.copyWith(
                                          color: c.cobalt,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: AppTheme.spaceMd),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            contact.name,
                                            style: text.titleMedium,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            contact.phone != null
                                                ? '${contact.email} · ${contact.phone}'
                                                : contact.email,
                                            style: text.bodyMedium,
                                          ),
                                          const SizedBox(height: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: c.surfaceNested,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                AppTheme.radiusPill,
                                              ),
                                            ),
                                            child: Text(
                                              'EMAIL & LIVE STREAM',
                                              style: text.labelSmall?.copyWith(
                                                fontSize: 10,
                                                color: c.textSecondary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.delete_outline_rounded,
                                        color: c.textSecondary,
                                      ),
                                      tooltip: 'Remove contact',
                                      onPressed: () => _removeContact(contact),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      const SizedBox(height: AppTheme.spaceLg),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.person_add_rounded),
                        label: const Text('Add Trusted Contact'),
                        onPressed: _showAddSheet,
                      ),
                    ],
                  ),
                ),
    );
  }
}
