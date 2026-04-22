import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class LearningPreferencesSection extends StatelessWidget {
  final double playbackSpeed;
  final String subtitleLanguage;
  final String downloadQuality;
  final double offlineStorageLimit;
  final ValueChanged<double> onPlaybackSpeedChanged;
  final ValueChanged<String> onSubtitleLanguageChanged;
  final ValueChanged<String> onDownloadQualityChanged;
  final ValueChanged<double> onStorageLimitChanged;

  const LearningPreferencesSection({
    super.key,
    required this.playbackSpeed,
    required this.subtitleLanguage,
    required this.downloadQuality,
    required this.offlineStorageLimit,
    required this.onPlaybackSpeedChanged,
    required this.onSubtitleLanguageChanged,
    required this.onDownloadQualityChanged,
    required this.onStorageLimitChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Learning Preferences', style: theme.textTheme.titleLarge),
        SizedBox(height: 2.h),

        // Playback Speed
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'speed',
                        color: theme.colorScheme.onSurfaceVariant,
                        size: 20,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Playback Speed',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${playbackSpeed.toStringAsFixed(2)}x',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Slider(
                value: playbackSpeed,
                min: 0.5,
                max: 2.0,
                divisions: 6,
                label: '${playbackSpeed.toStringAsFixed(2)}x',
                onChanged: onPlaybackSpeedChanged,
              ),
            ],
          ),
        ),

        SizedBox(height: 2.h),

        // Subtitle Language
        DropdownButtonFormField<String>(
          initialValue: subtitleLanguage,
          decoration: InputDecoration(
            labelText: 'Subtitle Language',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'subtitles',
                color: theme.colorScheme.onSurfaceVariant,
                size: 24,
              ),
            ),
          ),
          items: const [
            DropdownMenuItem(value: 'English', child: Text('English')),
            DropdownMenuItem(value: 'Spanish', child: Text('Spanish')),
            DropdownMenuItem(value: 'French', child: Text('French')),
            DropdownMenuItem(value: 'German', child: Text('German')),
            DropdownMenuItem(value: 'Chinese', child: Text('Chinese')),
            DropdownMenuItem(value: 'Japanese', child: Text('Japanese')),
          ],
          onChanged: (value) {
            if (value != null) {
              onSubtitleLanguageChanged(value);
            }
          },
        ),

        SizedBox(height: 2.h),

        // Download Quality
        DropdownButtonFormField<String>(
          initialValue: downloadQuality,
          decoration: InputDecoration(
            labelText: 'Download Quality',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'high_quality',
                color: theme.colorScheme.onSurfaceVariant,
                size: 24,
              ),
            ),
          ),
          items: const [
            DropdownMenuItem(value: 'Low', child: Text('Low (360p)')),
            DropdownMenuItem(value: 'Medium', child: Text('Medium (480p)')),
            DropdownMenuItem(value: 'High', child: Text('High (720p)')),
            DropdownMenuItem(
              value: 'Very High',
              child: Text('Very High (1080p)'),
            ),
          ],
          onChanged: (value) {
            if (value != null) {
              onDownloadQualityChanged(value);
            }
          },
        ),

        SizedBox(height: 2.h),

        // Offline Storage Limit
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'storage',
                        color: theme.colorScheme.onSurfaceVariant,
                        size: 20,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Offline Storage Limit',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${offlineStorageLimit.toStringAsFixed(1)} GB',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Slider(
                value: offlineStorageLimit,
                min: 1.0,
                max: 10.0,
                divisions: 9,
                label: '${offlineStorageLimit.toStringAsFixed(1)} GB',
                onChanged: onStorageLimitChanged,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
