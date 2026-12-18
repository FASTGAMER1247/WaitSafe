import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';
import '../services/location_helper.dart';
import 'check_in_prompt_screen.dart';

/// Displays an active journey with check-in, arrive, cancel, and emergency actions.
class ActiveJourneyScreen extends StatefulWidget {
  const ActiveJourneyScreen({
    super.key,
    required this.initialJourney,
    required this.onJourneyChanged,
  });

  final Journey initialJourney;
  final VoidCallback onJourneyChanged;

  @override
  State<ActiveJourneyScreen> createState() => _ActiveJourneyScreenState();
}

class _ActiveJourneyScreenState extends State<ActiveJourneyScreen> {
  late Journey _journey;
  Timer? _pingTimer;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _journey = widget.initialJourney;
    LocationHelper.tryPingServer(journeyId: _journey.id);
    _pingTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => LocationHelper.tryPingServer(journeyId: _journey.id),
    );
  }

  @override
  void dispose() {
    _pingTimer?.cancel();
    super.dispose();
  }

  Future<void> _runAction(Future<Journey> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final updated = await action();
      if (!mounted) return;
      setState(() => _journey = updated);
      widget.onJourneyChanged();
      if (updated.state == JourneyState.ARRIVED ||
          updated.state == JourneyState.CANCELLED) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _triggerEmergency() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final pos = await LocationHelper.tryGetCurrentPosition();
      await client.emergency.trigger(
        lat: pos?.latitude,
        lng: pos?.longitude,
        accuracyMeters: pos?.accuracy,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Emergency alert sent to your contacts.')),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Emergency alert failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_journey.state == JourneyState.CHECKIN_DUE ||
        _journey.state == JourneyState.GRACE) {
      return CheckInPromptScreen(
        destination: _journey.destination,
        isSubmitting: _busy,
        onConfirmSafe: () => _runAction(
          () => client.journey.confirmSafe(_journey.id!),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Active Journey')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _journey.destination,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text('State: ${_journey.state.name}'),
                    if (_journey.nextDeadlineAt != null)
                      Text(
                        'Next check-in (UTC): ${_journey.nextDeadlineAt!.toUtc().toIso8601String()}',
                      ),
                    const SizedBox(height: 8),
                    const Text(
                      'Contacts will be alerted if you miss a check-in.',
                    ),
                  ],
                ),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
            const Spacer(),
            ElevatedButton.icon(
              icon: const Icon(Icons.check_circle_outline),
              label: const Text("I've arrived safely"),
              onPressed: _busy
                  ? null
                  : () => _runAction(() => client.journey.arrive(_journey.id!)),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _busy
                  ? null
                  : () => _runAction(() => client.journey.cancel(_journey.id!)),
              child: const Text('Cancel Journey'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.warning_amber_rounded),
              label: const Text('Emergency Share'),
              onPressed: _busy ? null : _triggerEmergency,
            ),
          ],
        ),
      ),
    );
  }
}
