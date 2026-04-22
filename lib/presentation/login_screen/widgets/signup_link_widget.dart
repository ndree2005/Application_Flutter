import 'package:flutter/material.dart';

/// Sign up link widget for new users
class SignupLinkWidget extends StatelessWidget {
  final bool isEnabled;

  const SignupLinkWidget({super.key, this.isEnabled = true});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'New student?',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        TextButton(
          onPressed: isEnabled
              ? () {
                  // TODO: Navigate to sign up screen
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Sign up feature coming soon'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              : null,
          child: Text(
            'Sign Up',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
