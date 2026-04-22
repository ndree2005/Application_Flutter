import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class AcademicDetailsSection extends StatelessWidget {
  const AcademicDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, dynamic>> enrolledCourses = [
      {
        "id": 1,
        "name": "Advanced Machine Learning",
        "progress": 0.75,
        "status": "In Progress",
      },
      {
        "id": 2,
        "name": "Data Structures & Algorithms",
        "progress": 1.0,
        "status": "Completed",
      },
      {
        "id": 3,
        "name": "Mobile App Development",
        "progress": 0.45,
        "status": "In Progress",
      },
    ];

    final List<Map<String, dynamic>> achievements = [
      {
        "id": 1,
        "name": "Quick Learner",
        "icon": "emoji_events",
        "description": "Completed 5 courses in 3 months",
      },
      {
        "id": 2,
        "name": "Perfect Score",
        "icon": "star",
        "description": "Achieved 100% in final exam",
      },
      {
        "id": 3,
        "name": "Active Participant",
        "icon": "forum",
        "description": "Contributed to 50+ discussions",
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Academic Details', style: theme.textTheme.titleLarge),
        SizedBox(height: 2.h),

        // Statistics Cards
        Row(
          children: [
            Expanded(
              child: _StatCard(
                title: 'Enrolled',
                value: '8',
                icon: 'book',
                color: theme.colorScheme.primary,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: _StatCard(
                title: 'Completed',
                value: '12',
                icon: 'check_circle',
                color: theme.colorScheme.tertiary,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: _StatCard(
                title: 'Certificates',
                value: '10',
                icon: 'workspace_premium',
                color: Colors.amber,
              ),
            ),
          ],
        ),

        SizedBox(height: 2.h),

        // Enrolled Courses
        Text('Current Courses', style: theme.textTheme.titleMedium),
        SizedBox(height: 1.h),

        ...enrolledCourses.map(
          (course) => Container(
            margin: EdgeInsets.only(bottom: 1.h),
            padding: EdgeInsets.all(3.w),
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
                    Expanded(
                      child: Text(
                        course["name"] as String,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 2.w,
                        vertical: 0.5.h,
                      ),
                      decoration: BoxDecoration(
                        color:
                            (course["status"] == "Completed"
                                    ? theme.colorScheme.tertiary
                                    : theme.colorScheme.primary)
                                .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        course["status"] as String,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: course["status"] == "Completed"
                              ? theme.colorScheme.tertiary
                              : theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: course["progress"] as double,
                          minHeight: 6,
                          backgroundColor: theme.colorScheme.outline.withValues(
                            alpha: 0.2,
                          ),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            course["status"] == "Completed"
                                ? theme.colorScheme.tertiary
                                : theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      '${((course["progress"] as double) * 100).toInt()}%',
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 2.h),

        // Achievement Badges
        Text('Achievement Badges', style: theme.textTheme.titleMedium),
        SizedBox(height: 1.h),

        Wrap(
          spacing: 2.w,
          runSpacing: 1.h,
          children: achievements
              .map(
                (achievement) => Container(
                  width: 28.w,
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withValues(
                            alpha: 0.1,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: CustomIconWidget(
                          iconName: achievement["icon"] as String,
                          color: theme.colorScheme.primary,
                          size: 24,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        achievement["name"] as String,
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          CustomIconWidget(iconName: icon, color: color, size: 24),
          SizedBox(height: 0.5.h),
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            title,
            style: theme.textTheme.labelSmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
