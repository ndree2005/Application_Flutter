import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Progress overview widget showing completion percentages for enrolled courses
class ProgressOverviewWidget extends StatelessWidget {
  ProgressOverviewWidget({super.key});

  final List<Map<String, dynamic>> _enrolledCourses = [
    {
      "id": 1,
      "title": "Advanced Machine Learning",
      "progress": 0.75,
      "color": 0xFF2563EB,
      "completedLectures": 15,
      "totalLectures": 20,
    },
    {
      "id": 2,
      "title": "Data Structures & Algorithms",
      "progress": 0.60,
      "color": 0xFF059669,
      "completedLectures": 12,
      "totalLectures": 20,
    },
    {
      "id": 3,
      "title": "Mobile App Development",
      "progress": 0.45,
      "color": 0xFFD97706,
      "completedLectures": 9,
      "totalLectures": 20,
    },
  ];

  void _navigateToCourse(BuildContext context, Map<String, dynamic> course) {
    Navigator.pushNamed(context, '/course-catalog');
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Progress Overview',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/course-catalog');
                  },
                  child: Text(
                    'View All',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 1.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _enrolledCourses.length,
            separatorBuilder: (context, index) => SizedBox(height: 1.5.h),
            itemBuilder: (context, index) {
              final course = _enrolledCourses[index];
              return _buildCourseProgressCard(context, course);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCourseProgressCard(
    BuildContext context,
    Map<String, dynamic> course,
  ) {
    final theme = Theme.of(context);
    final progress = course["progress"] as double;
    final color = Color(course["color"] as int);
    final completedLectures = course["completedLectures"] as int;
    final totalLectures = course["totalLectures"] as int;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _navigateToCourse(context, course),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(3.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 1.w,
                    height: 6.h,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course["title"] as String,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          '$completedLectures of $totalLectures lectures completed',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.5.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 1.h,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
