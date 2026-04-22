import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Recent activity widget displaying lecture completions, submissions, and feedback
class RecentActivityWidget extends StatelessWidget {
  RecentActivityWidget({super.key});

  final List<Map<String, dynamic>> _recentActivities = [
    {
      "id": 1,
      "type": "completion",
      "title": "Completed lecture: Neural Networks Basics",
      "course": "Advanced Machine Learning",
      "timestamp": DateTime.now().subtract(const Duration(hours: 2)),
      "icon": "check_circle",
      "color": 0xFF059669,
    },
    {
      "id": 2,
      "type": "submission",
      "title": "Submitted assignment: Binary Search Tree Implementation",
      "course": "Data Structures & Algorithms",
      "timestamp": DateTime.now().subtract(const Duration(hours: 5)),
      "icon": "assignment_turned_in",
      "color": 0xFF2563EB,
    },
    {
      "id": 3,
      "type": "feedback",
      "title": "Received feedback on Flutter UI Project",
      "course": "Mobile App Development",
      "feedback":
          "Excellent work! Your UI implementation is clean and follows best practices.",
      "timestamp": DateTime.now().subtract(const Duration(days: 1)),
      "icon": "rate_review",
      "color": 0xFFD97706,
    },
    {
      "id": 4,
      "type": "completion",
      "title": "Completed lecture: Sorting Algorithms",
      "course": "Data Structures & Algorithms",
      "timestamp": DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      "icon": "check_circle",
      "color": 0xFF059669,
    },
  ];

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 1.h),
            child: Text(
              'Recent Activity',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 1.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _recentActivities.length,
            separatorBuilder: (context, index) => SizedBox(height: 1.5.h),
            itemBuilder: (context, index) {
              final activity = _recentActivities[index];
              return _buildActivityCard(context, activity);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard(
    BuildContext context,
    Map<String, dynamic> activity,
  ) {
    final theme = Theme.of(context);
    final color = Color(activity["color"] as int);
    final timestamp = activity["timestamp"] as DateTime;
    final hasFeedback = activity.containsKey("feedback");

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: EdgeInsets.all(3.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: activity["icon"] as String,
                size: 24,
                color: color,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity["title"] as String,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    activity["course"] as String,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  hasFeedback
                      ? Column(
                          children: [
                            SizedBox(height: 1.h),
                            Container(
                              padding: EdgeInsets.all(2.w),
                              decoration: BoxDecoration(
                                color:
                                    theme.colorScheme.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                activity["feedback"] as String,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        )
                      : const SizedBox.shrink(),
                  SizedBox(height: 0.5.h),
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'access_time',
                        size: 12,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        _formatTimestamp(timestamp),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
