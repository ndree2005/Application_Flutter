import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Quick actions widget providing thumb-friendly access to key features
class QuickActionsWidget extends StatelessWidget {
  QuickActionsWidget({super.key});

  final List<Map<String, dynamic>> _quickActions = [
    {
      "id": 1,
      "title": "Continue Watching",
      "subtitle": "3 lectures",
      "icon": "play_circle_filled",
      "color": 0xFF2563EB,
      "route": "/student-dashboard",
    },
    {
      "id": 2,
      "title": "Assignments Due",
      "subtitle": "5 pending",
      "icon": "assignment",
      "color": 0xFFD97706,
      "route": "/assignment-submission",
    },
    {
      "id": 3,
      "title": "Messages",
      "subtitle": "2 unread",
      "icon": "message",
      "color": 0xFF059669,
      "route": "/student-dashboard",
    },
    {
      "id": 4,
      "title": "Downloads",
      "subtitle": "12 files",
      "icon": "download",
      "color": 0xFF7C3AED,
      "route": "/student-dashboard",
    },
  ];

  void _handleActionTap(BuildContext context, Map<String, dynamic> action) {
    final route = action["route"] as String;
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 1.h),
            child: Text(
              'Quick Actions',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 1.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 3.w,
              mainAxisSpacing: 1.3.h,
              childAspectRatio: 1.5,
            ),
            itemCount: _quickActions.length,
            itemBuilder: (context, index) {
              final action = _quickActions[index];
              return _buildActionCard(context, action);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, Map<String, dynamic> action) {
    final theme = Theme.of(context);
    final color = Color(action["color"] as int);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _handleActionTap(context, action),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(2.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CustomIconWidget(
                  iconName: action["icon"] as String,
                  size: 24,
                  color: color,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                action["title"] as String,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 0.5.h),
              Text(
                action["subtitle"] as String,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
