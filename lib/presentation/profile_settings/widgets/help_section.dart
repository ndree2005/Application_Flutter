import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class HelpSection extends StatelessWidget {
  const HelpSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Help & Support', style: theme.textTheme.titleLarge),
        SizedBox(height: 2.h),

        // FAQ
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CustomIconWidget(
            iconName: 'help',
            color: theme.colorScheme.onSurfaceVariant,
            size: 24,
          ),
          title: Text(
            'Frequently Asked Questions',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: const Text('Find answers to common questions'),
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 24,
          ),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('FAQ page coming soon'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),

        SizedBox(height: 1.h),

        // Contact Support
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CustomIconWidget(
            iconName: 'support_agent',
            color: theme.colorScheme.onSurfaceVariant,
            size: 24,
          ),
          title: Text(
            'Contact Support',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: const Text('Get help from our support team'),
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 24,
          ),
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Contact Support'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Email: support@spadalearning.edu'),
                    SizedBox(height: 1.h),
                    const Text('Phone: +1 (800) 123-4567'),
                    SizedBox(height: 1.h),
                    const Text('Hours: Mon-Fri, 9 AM - 5 PM EST'),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'),
                  ),
                ],
              ),
            );
          },
        ),

        SizedBox(height: 1.h),

        // App Version
        Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'App Version',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    'Version 2.5.1 (Build 251)',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('You are using the latest version'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                child: const Text('Check for Updates'),
              ),
            ],
          ),
        ),

        SizedBox(height: 2.h),

        // Legal Links
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Terms of Service page coming soon'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Terms of Service'),
            ),
            Text(' • ', style: theme.textTheme.bodySmall),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Privacy Policy page coming soon'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Privacy Policy'),
            ),
          ],
        ),
      ],
    );
  }
}
