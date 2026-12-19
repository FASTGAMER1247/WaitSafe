// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/app_theme.dart';

class SignInScreen extends StatefulWidget {
  final Widget child;
  const SignInScreen({super.key, required this.child});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isSignedIn = false;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_updateSignedInState);
    _isSignedIn = client.auth.isAuthenticated;
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_updateSignedInState);
    super.dispose();
  }

  void _updateSignedInState() {
    setState(() {
      _isSignedIn = client.auth.isAuthenticated;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isSignedIn) return widget.child;

    final c = context.wsColors;
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: c.surface,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(AppTheme.spaceOuter),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Brand mark & headline
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: c.cobalt,
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusButton),
                        ),
                        child: const Icon(
                          Icons.shield_outlined,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: AppTheme.spaceMd),
                      Text('WaitSafe', style: text.headlineLarge),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceMd),
                  Text(
                    "If you can't say you're safe, WaitSafe tells someone who can help.",
                    style: text.bodyLarge?.copyWith(color: c.textSecondary),
                  ),
                  const SizedBox(height: AppTheme.spaceSection),

                  // Elevated borderless sign-in card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spaceOuter),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text('Sign in', style: text.headlineMedium),
                          const SizedBox(height: AppTheme.spaceXs),
                          Text(
                            'Access your journeys and trusted contacts.',
                            style: text.bodyMedium,
                          ),
                          const SizedBox(height: AppTheme.spaceLg),
                          SignInWidget(
                            client: client,
                            onAuthenticated: () {
                              context.showSnackBar(
                                message: 'Signed in.',
                                backgroundColor: c.safeTint,
                                foregroundColor: c.safe,
                              );
                            },
                            onError: (error) {
                              context.showSnackBar(
                                message: 'Authentication failed: $error',
                                backgroundColor: colors.errorContainer,
                                foregroundColor: colors.onErrorContainer,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spaceLg),

                  // Honest safety copy footer
                  Container(
                    padding: const EdgeInsets.all(AppTheme.spaceLg),
                    decoration: BoxDecoration(
                      color: c.surfaceContainer,
                      borderRadius:
                          BorderRadius.circular(AppTheme.radiusNested),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 18,
                          color: c.cobalt,
                        ),
                        const SizedBox(width: AppTheme.spaceSm),
                        Expanded(
                          child: Text(
                            'Contacts will be alerted if you miss a check-in. '
                            'WaitSafe supplements emergency services and does not replace them.',
                            style: text.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension on BuildContext {
  void showSnackBar({
    required String message,
    required Color backgroundColor,
    required Color foregroundColor,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: foregroundColor)),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 5),
      ),
    );
  }
}
