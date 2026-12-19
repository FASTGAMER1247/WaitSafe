import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

/// Full-screen check-in prompt with Grace Amber tint surface, tabular
/// countdown, and large accessible "I'm safe" action.
class CheckInPromptScreen extends StatefulWidget {
  const CheckInPromptScreen({
    super.key,
    required this.destination,
    required this.onConfirmSafe,
    this.onArrived,
    this.deadline,
    this.isSubmitting = false,
  });

  final String destination;
  final VoidCallback onConfirmSafe;
  final VoidCallback? onArrived;
  final DateTime? deadline;
  final bool isSubmitting;

  @override
  State<CheckInPromptScreen> createState() => _CheckInPromptScreenState();
}

class _CheckInPromptScreenState extends State<CheckInPromptScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.deadline != null) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _countdown() {
    final target = widget.deadline;
    if (target == null) return '--:--';
    final diff = target.toUtc().difference(DateTime.now().toUtc());
    if (diff.isNegative) return '00:00';
    final mins = diff.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = diff.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wsColors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: c.graceTint,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.spaceSection),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: c.surfaceContainer,
                    borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  ),
                  child: Icon(
                    Icons.notifications_active_rounded,
                    size: 36,
                    color: c.grace,
                    semanticLabel: 'Check-in due',
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spaceLg),
              Text(
                'Check-in due',
                textAlign: TextAlign.center,
                style: text.headlineLarge?.copyWith(color: c.grace),
              ),
              const SizedBox(height: AppTheme.spaceSm),
              Text(
                'Destination: ${widget.destination}',
                textAlign: TextAlign.center,
                style: text.titleLarge,
              ),
              if (widget.deadline != null) ...[
                const SizedBox(height: AppTheme.spaceSection),
                Text(
                  'GRACE PERIOD REMAINING',
                  textAlign: TextAlign.center,
                  style: text.labelSmall?.copyWith(color: c.grace),
                ),
                const SizedBox(height: AppTheme.spaceXs),
                Text(
                  _countdown(),
                  textAlign: TextAlign.center,
                  style: text.displayLarge?.copyWith(
                    color: c.grace,
                    fontSize: 44,
                  ),
                ),
              ],
              const SizedBox(height: AppTheme.spaceLg),
              Text(
                'Your trusted contacts will be alerted if you miss this check-in.',
                textAlign: TextAlign.center,
                style: text.bodyLarge?.copyWith(color: c.textPrimary),
              ),
              const Spacer(),
              SizedBox(
                height: 68,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c.safe,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: widget.isSubmitting
                      ? null
                      : () {
                          HapticFeedback.lightImpact();
                          widget.onConfirmSafe();
                        },
                  icon: widget.isSubmitting
                      ? const SizedBox.shrink()
                      : const Icon(Icons.verified_user_rounded, size: 24),
                  label: widget.isSubmitting
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "I'm safe",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),
              if (widget.onArrived != null) ...[
                const SizedBox(height: AppTheme.spaceMd),
                OutlinedButton.icon(
                  icon: const Icon(Icons.flag_rounded),
                  label: const Text("I've arrived at destination"),
                  onPressed: widget.isSubmitting
                      ? null
                      : () {
                          HapticFeedback.lightImpact();
                          widget.onArrived!();
                        },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
