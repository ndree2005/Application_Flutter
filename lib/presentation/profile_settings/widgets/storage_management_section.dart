import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class StorageManagementSection extends StatelessWidget {
  const StorageManagementSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final double cacheSize = 1.2; // GB
    final double downloadedContent = 3.8; // GB
    final double totalStorage = 5.0; // GB
    final double usedStorage = cacheSize + downloadedContent;
    final double storagePercentage = (usedStorage / totalStorage).clamp(
      0.0,
      1.0,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Storage Management', style: theme.textTheme.titleLarge),
        SizedBox(height: 2.h),

        // Storage Overview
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
                  Text(
                    'Storage Used',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${usedStorage.toStringAsFixed(1)} / ${totalStorage.toStringAsFixed(1)} GB',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: storagePercentage,
                  minHeight: 8,
                  backgroundColor: theme.colorScheme.outline.withValues(
                    alpha: 0.2,
                  ),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    storagePercentage > 0.8
                        ? theme.colorScheme.error
                        : theme.colorScheme.primary,
                  ),
                ),
              ),
              SizedBox(height: 2.h),

              // Storage Breakdown
              _StorageItem(
                label: 'Cache',
                size: cacheSize,
                color: theme.colorScheme.primary,
              ),
              SizedBox(height: 1.h),
              _StorageItem(
                label: 'Downloaded Content',
                size: downloadedContent,
                color: theme.colorScheme.tertiary,
              ),
            ],
          ),
        ),

        SizedBox(height: 2.h),

        // Storage Actions
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Clear Cache'),
                      content: Text(
                        'This will free up ${cacheSize.toStringAsFixed(1)} GB of storage. Downloaded content will not be affected.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Cache cleared successfully'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                          child: const Text('Clear'),
                        ),
                      ],
                    ),
                  );
                },
                icon: CustomIconWidget(
                  iconName: 'delete_sweep',
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                label: const Text('Clear Cache'),
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/student-dashboard');
                },
                icon: CustomIconWidget(
                  iconName: 'download',
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                label: const Text('Manage Downloads'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StorageItem extends StatelessWidget {
  final String label;
  final double size;
  final Color color;

  const _StorageItem({
    required this.label,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 2.w),
        Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
        Text(
          '${size.toStringAsFixed(1)} GB',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
