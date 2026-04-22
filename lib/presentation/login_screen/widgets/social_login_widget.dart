import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_widget.dart';

/// Social login options widget with Google and Microsoft authentication
class SocialLoginWidget extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onGoogleLogin;
  final VoidCallback onMicrosoftLogin;

  const SocialLoginWidget({
    super.key,
    required this.isLoading,
    required this.onGoogleLogin,
    required this.onMicrosoftLogin,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Divider with "OR" text
        Row(
          children: [
            Expanded(
              child: Divider(color: theme.colorScheme.outline, thickness: 1),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Text(
                'OR',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Divider(color: theme.colorScheme.outline, thickness: 1),
            ),
          ],
        ),
        SizedBox(height: 3.h),

        // Social login buttons
        Row(
          children: [
            // Google login button
            Expanded(
              child: OutlinedButton(
                onPressed: isLoading ? null : onGoogleLogin,
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  side: BorderSide(color: theme.colorScheme.outline),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomImageWidget(
                      imageUrl: 'https://www.google.com/favicon.ico',
                      width: 5.w,
                      height: 5.w,
                      fit: BoxFit.contain,
                      semanticLabel:
                          'Google logo icon in red, blue, yellow, and green colors',
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Google',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 3.w),

            // Microsoft login button
            Expanded(
              child: OutlinedButton(
                onPressed: isLoading ? null : onMicrosoftLogin,
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  side: BorderSide(color: theme.colorScheme.outline),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomImageWidget(
                      imageUrl: 'https://www.microsoft.com/favicon.ico',
                      width: 5.w,
                      height: 5.w,
                      fit: BoxFit.contain,
                      semanticLabel:
                          'Microsoft logo icon with four colored squares in red, green, blue, and yellow',
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Microsoft',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
