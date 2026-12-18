// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitsafe_client/waitsafe_client.dart';

import '../client.dart';

/// Live contact status view streaming updates from `StatusEndpoint.watch` (F4).
class ContactStatusScreen extends StatefulWidget {
  const ContactStatusScreen({super.key, required this.journeyId});

  final int journeyId;

  @override
  State<ContactStatusScreen> createState() => _ContactStatusScreenState();
}

class _ContactStatusScreenState extends State<ContactStatusScreen> {
  LocationPing? _latestPing;

  @override
  void initState() {
    super.initState();
    _loadLatestLocation();
  }

  Future<void> _loadLatestLocation() async {
    try {
      final ping = await client.status.getLatestLocation(widget.journeyId);
      if (!mounted) return;
      setState(() => _latestPing = ping);
    } catch (_) {
      // Non-fatal: status stream still displays journey state.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Journey #${widget.journeyId} Status')),
      body: StreamBuilder<Journey>(
        stream: client.status.watch(widget.journeyId),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'Unable to watch journey: ${snapshot.error}',
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final journey = snapshot.data!;
          final ping = _latestPing;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (journey.demoMode)
                const Card(
                  color: Colors.amberAccent,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      'DEMO MODE — compressed timings, not a real emergency.',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Text(
                journey.destination,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('Status: ${journey.state.name}'),
              Text(
                'Last updated (UTC): ${journey.updatedAt.toUtc().toIso8601String()}',
              ),
              if (journey.nextDeadlineAt != null)
                Text(
                  'Next deadline (UTC): ${journey.nextDeadlineAt!.toUtc().toIso8601String()}',
                ),
              const Divider(height: 24),
              if (ping != null) ...[
                Text('Last known coordinates: ${ping.lat}, ${ping.lng}'),
                SelectableText(
                  'Map link: https://maps.google.com/?q=${ping.lat},${ping.lng}',
                ),
              ] else
                const Text('Last known coordinates: unavailable'),
            ],
          );
        },
      ),
    );
  }
}
