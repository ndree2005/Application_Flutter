import 'package:flutter/material.dart';

/// Navigation item configuration for bottom bar
enum BottomBarItem { dashboard, courses, schedule, profile }

/// Custom bottom navigation bar widget for Spada Learning application
/// Implements bottom-heavy thumb zone strategy with persistent navigation access
class CustomBottomBar extends StatelessWidget {
  /// Currently selected navigation item
  final BottomBarItem currentItem;

  /// Callback when navigation item is tapped
  final ValueChanged<BottomBarItem>? onItemTapped;

  /// Optional badge count for dashboard (assignments/notifications)
  final int? dashboardBadgeCount;

  /// Optional badge count for schedule (upcoming classes)
  final int? scheduleBadgeCount;

  const CustomBottomBar({
    super.key,
    required this.currentItem,
    this.onItemTapped,
    this.dashboardBadgeCount,
    this.scheduleBadgeCount,
  });

  /// Get route path for navigation item
  String _getRoutePath(BottomBarItem item) {
    switch (item) {
      case BottomBarItem.dashboard:
        return '/student-dashboard';
      case BottomBarItem.courses:
        return '/course-catalog';
      case BottomBarItem.schedule:
        return '/student-dashboard'; // Schedule is part of dashboard
      case BottomBarItem.profile:
        return '/profile-settings';
    }
  }

  /// Get icon for navigation item
  IconData _getIcon(BottomBarItem item, bool isSelected) {
    switch (item) {
      case BottomBarItem.dashboard:
        return isSelected ? Icons.home : Icons.home_outlined;
      case BottomBarItem.courses:
        return isSelected ? Icons.book : Icons.book_outlined;
      case BottomBarItem.schedule:
        return isSelected
            ? Icons.calendar_today
            : Icons.calendar_today_outlined;
      case BottomBarItem.profile:
        return isSelected ? Icons.person : Icons.person_outlined;
    }
  }

  /// Get label for navigation item
  String _getLabel(BottomBarItem item) {
    switch (item) {
      case BottomBarItem.dashboard:
        return 'Dashboard';
      case BottomBarItem.courses:
        return 'Courses';
      case BottomBarItem.schedule:
        return 'Schedule';
      case BottomBarItem.profile:
        return 'Profile';
    }
  }

  /// Get badge count for navigation item
  int? _getBadgeCount(BottomBarItem item) {
    switch (item) {
      case BottomBarItem.dashboard:
        return dashboardBadgeCount;
      case BottomBarItem.schedule:
        return scheduleBadgeCount;
      default:
        return null;
    }
  }

  /// Handle navigation item tap
  void _handleItemTap(BuildContext context, BottomBarItem item) {
    if (item == currentItem) return;

    // Call callback if provided
    onItemTapped?.call(item);

    // Navigate to route
    final routePath = _getRoutePath(item);
    Navigator.pushReplacementNamed(context, routePath);
  }

  /// Build navigation item with badge support
  Widget _buildNavItem(BuildContext context, BottomBarItem item) {
    final isSelected = currentItem == item;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final badgeCount = _getBadgeCount(item);
    final hasBadge = badgeCount != null && badgeCount > 0;

    return Expanded(
      child: InkWell(
        onTap: () => _handleItemTap(context, item),
        splashColor: colorScheme.primary.withValues(alpha: 0.1),
        highlightColor: colorScheme.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon with badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    _getIcon(item, isSelected),
                    size: 24,
                    color: isSelected
                        ? colorScheme.primary
                        : theme.bottomNavigationBarTheme.unselectedItemColor,
                  ),
                  if (hasBadge)
                    Positioned(
                      right: -8,
                      top: -4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.error,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.scaffoldBackgroundColor,
                            width: 2,
                          ),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Center(
                          child: Text(
                            badgeCount > 99 ? '99+' : badgeCount.toString(),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onError,
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              height: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              // Label
              Text(
                _getLabel(item),
                style: isSelected
                    ? theme.bottomNavigationBarTheme.selectedLabelStyle
                    : theme.bottomNavigationBarTheme.unselectedLabelStyle,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.bottomNavigationBarTheme.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(context, BottomBarItem.dashboard),
              _buildNavItem(context, BottomBarItem.courses),
              _buildNavItem(context, BottomBarItem.schedule),
              _buildNavItem(context, BottomBarItem.profile),
            ],
          ),
        ),
      ),
    );
  }
}
