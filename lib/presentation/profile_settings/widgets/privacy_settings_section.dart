import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class PrivacySettingsSection extends StatelessWidget {
  final bool profileVisible;
  final bool activitySharing;
  final bool dataCollection;
  final ValueChanged<bool> onProfileVisibleChanged;
  final ValueChanged<bool> onActivitySharingChanged;
  final ValueChanged<bool> onDataCollectionChanged;

  const PrivacySettingsSection({
    super.key,
    required this.profileVisible,
    required this.activitySharing,
    required this.dataCollection,
    required this.onProfileVisibleChanged,
    required this.onActivitySharingChanged,
    required this.onDataCollectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Privacy Settings', style: theme.textTheme.titleLarge),
        SizedBox(height: 2.h),

        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            children: [
              _PrivacyToggle(
                title: 'Profile Visibility',
                subtitle: 'Make your profile visible to other students',
                icon: 'visibility',
                value: profileVisible,
                onChanged: onProfileVisibleChanged,
              ),
              Divider(
                height: 1,
                color: theme.colorScheme.outline.withValues(alpha: 0.2),
              ),
              _PrivacyToggle(
                title: 'Activity Sharing',
                subtitle: 'Share your learning activity with connections',
                icon: 'share',
                value: activitySharing,
                onChanged: onActivitySharingChanged,
              ),
              Divider(
                height: 1,
                color: theme.colorScheme.outline.withValues(alpha: 0.2),
              ),
              _PrivacyToggle(
                title: 'Data Collection',
                subtitle: 'Allow anonymous usage data collection',
                icon: 'analytics',
                value: dataCollection,
                onChanged: onDataCollectionChanged,
              ),
            ],
          ),
        ),

        SizedBox(height: 2.h),

        Container(
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              CustomIconWidget(
                iconName: 'lock',
                color: theme.colorScheme.primary,
                size: 20,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Privacy Matters',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      'We respect your privacy and protect your data. View our privacy policy for more details.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PrivacyToggle extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _PrivacyToggle({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      leading: CustomIconWidget(
        iconName: icon,
        color: theme.colorScheme.onSurfaceVariant,
        size: 24,
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(subtitle, style: theme.textTheme.bodySmall),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }
}
