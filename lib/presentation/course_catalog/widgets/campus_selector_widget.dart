import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Campus selector widget for filtering courses by campus
class CampusSelectorWidget extends StatelessWidget {
  final String selectedCampus;
  final ValueChanged<String> onCampusChanged;

  const CampusSelectorWidget({
    super.key,
    required this.selectedCampus,
    required this.onCampusChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final campuses = [
      'All Campuses',
      'Stanford University',
      'MIT',
      'Harvard University',
      'UC Berkeley',
      'Yale University',
    ];

    return Container(
      height: 6.h,
      color: theme.colorScheme.surface,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: campuses.length,
        itemBuilder: (context, index) {
          final campus = campuses[index];
          final isSelected = campus == selectedCampus;

          return Padding(
            padding: EdgeInsets.only(right: 2.w),
            child: ChoiceChip(
              label: Text(campus),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  onCampusChanged(campus);
                }
              },
              labelStyle: theme.textTheme.bodyMedium?.copyWith(
                color: isSelected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
              backgroundColor: theme.colorScheme.surface,
              selectedColor: theme.colorScheme.primary,
              side: BorderSide(
                color: isSelected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outline.withValues(alpha: 0.3),
              ),
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
            ),
          );
        },
      ),
    );
  }
}
