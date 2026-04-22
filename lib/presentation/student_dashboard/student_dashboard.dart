import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/greeting_header_widget.dart';
import './widgets/progress_overview_widget.dart';
import './widgets/quick_actions_widget.dart';
import './widgets/recent_activity_widget.dart';
import './widgets/today_schedule_widget.dart';

/// Student Dashboard Screen
/// Provides comprehensive overview of academic progress and quick access to learning activities
class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  bool _isOfflineMode = false;

  // Mock data for student information
  final Map<String, dynamic> _studentData = {
    "name": "Sarah Johnson",
    "semester": "Spring 2026",
    "campus": "Central Campus",
    "avatar":
        "https://img.rocket.new/generatedImages/rocket_gen_img_149f3bcac-1763298667408.png",
    "avatarSemanticLabel":
        "Profile photo of a young woman with long brown hair wearing a light blue shirt",
  };

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
  }

  /// Check network connectivity status
  Future<void> _checkConnectivity() async {
    // Simulate connectivity check
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _isOfflineMode = false;
    });
  }

  /// Handle pull-to-refresh action
  Future<void> _handleRefresh() async {
    setState(() {});

    // Simulate data refresh with haptic feedback
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {});
    }
  }

  /// Navigate to search courses screen
  void _navigateToSearch() {
    Navigator.pushNamed(context, '/course-catalog');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar.standard(
        title: _studentData["campus"] as String,
        actions: [
          // Connection indicator
          Padding(
            padding: EdgeInsets.only(right: 2.w),
            child: Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: _isOfflineMode
                      ? theme.colorScheme.error.withValues(alpha: 0.1)
                      : theme.colorScheme.tertiary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName: _isOfflineMode ? 'cloud_off' : 'cloud_done',
                      size: 16,
                      color: _isOfflineMode
                          ? theme.colorScheme.error
                          : theme.colorScheme.tertiary,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      _isOfflineMode ? 'Offline' : 'Online',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: _isOfflineMode
                            ? theme.colorScheme.error
                            : theme.colorScheme.tertiary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _handleRefresh,
          color: theme.colorScheme.primary,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Greeting Header
              SliverToBoxAdapter(
                child: GreetingHeaderWidget(
                  studentName: _studentData["name"] as String,
                  semester: _studentData["semester"] as String,
                  avatarUrl: _studentData["avatar"] as String,
                  avatarSemanticLabel:
                      _studentData["avatarSemanticLabel"] as String,
                ),
              ),

              // Today's Schedule
              SliverToBoxAdapter(child: TodayScheduleWidget()),

              // Quick Actions
              SliverToBoxAdapter(child: QuickActionsWidget()),

              // Progress Overview
              SliverToBoxAdapter(child: ProgressOverviewWidget()),

              // Recent Activity
              SliverToBoxAdapter(child: RecentActivityWidget()),

              // Bottom spacing
              SliverToBoxAdapter(child: SizedBox(height: 10.h)),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToSearch,
        icon: CustomIconWidget(
          iconName: 'search',
          size: 20,
          color: theme.colorScheme.onPrimary,
        ),
        label: Text(
          '_',
        ),
        backgroundColor: theme.colorScheme.primary,
      ),
      bottomNavigationBar: CustomBottomBar(
        currentItem: BottomBarItem.dashboard,
        dashboardBadgeCount: 3,
        scheduleBadgeCount: 2,
      ),
    );
  }
}
