// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Full-screen check-in prompt with one large accessible "I'm safe" button.
class CheckInPromptScreen extends StatelessWidget {
  const CheckInPromptScreen({
    super.key,
    required this.destination,
    required this.onConfirmSafe,
    this.isSubmitting = false,
  });

  final String destination;
  final VoidCallback onConfirmSafe;
  final bool isSubmitting;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.timer_outlined,
                size: 72,
                color: theme.colorScheme.primary,
                semanticLabel: 'Check-in due',
              ),
              const SizedBox(height: 16),
              Text(
                'Check-in due',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Destination: $destination',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Text(
                'Your trusted contacts will be alerted if you miss this check-in.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 36),
              SizedBox(
                height: 88,
                child: ElevatedButton(
                  onPressed: isSubmitting ? null : onConfirmSafe,
                  child: isSubmitting
                      ? const CircularProgressIndicator()
                      : const Text(
                          "I'm safe",
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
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
