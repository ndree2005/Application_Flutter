import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class AppSettingsSection extends StatelessWidget {
  final String themeMode;
  final String appLanguage;
  final ValueChanged<String> onThemeModeChanged;
  final ValueChanged<String> onLanguageChanged;

  const AppSettingsSection({
    super.key,
    required this.themeMode,
    required this.appLanguage,
    required this.onThemeModeChanged,
    required this.onLanguageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('App Settings', style: theme.textTheme.titleLarge),
        SizedBox(height: 2.h),

        // Theme Mode
        DropdownButtonFormField<String>(
          initialValue: themeMode,
          decoration: InputDecoration(
            labelText: 'Theme',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'palette',
                color: theme.colorScheme.onSurfaceVariant,
                size: 24,
              ),
            ),
          ),
          items: const [
            DropdownMenuItem(value: 'Light', child: Text('Light')),
            DropdownMenuItem(value: 'Dark', child: Text('Dark')),
            DropdownMenuItem(value: 'Auto', child: Text('Auto (System)')),
          ],
          onChanged: (value) {
            if (value != null) {
              onThemeModeChanged(value);
            }
          },
        ),

        SizedBox(height: 2.h),

        // Language
        DropdownButtonFormField<String>(
          initialValue: appLanguage,
          decoration: InputDecoration(
            labelText: 'Language',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'language',
                color: theme.colorScheme.onSurfaceVariant,
                size: 24,
              ),
            ),
          ),
          items: const [
            DropdownMenuItem(value: 'English', child: Text('English')),
            DropdownMenuItem(value: 'Spanish', child: Text('Español')),
            DropdownMenuItem(value: 'French', child: Text('Français')),
            DropdownMenuItem(value: 'German', child: Text('Deutsch')),
            DropdownMenuItem(value: 'Chinese', child: Text('中文')),
            DropdownMenuItem(value: 'Japanese', child: Text('日本語')),
            DropdownMenuItem(value: 'Arabic', child: Text('العربية')),
          ],
          onChanged: (value) {
            if (value != null) {
              onLanguageChanged(value);
            }
          },
        ),

        SizedBox(height: 2.h),

        // Accessibility Options
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CustomIconWidget(
            iconName: 'accessibility',
            color: theme.colorScheme.onSurfaceVariant,
            size: 24,
          ),
          title: Text(
            'Accessibility Options',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: const Text('Font size, contrast, and more'),
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 24,
          ),
          onTap: () {
            // Navigate to accessibility settings
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Accessibility settings coming soon'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),
      ],
    );
  }
}
