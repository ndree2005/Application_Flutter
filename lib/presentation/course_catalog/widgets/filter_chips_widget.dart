import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Filter chips widget for displaying active filters
class FilterChipsWidget extends StatelessWidget {
  final List<String> filters;
  final ValueChanged<String> onRemoveFilter;

  const FilterChipsWidget({
    super.key,
    required this.filters,
    required this.onRemoveFilter,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 6.h,
      color: theme.colorScheme.surface,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];

          return Padding(
            padding: EdgeInsets.only(right: 2.w),
            child: Chip(
              label: Text(filter),
              deleteIcon: CustomIconWidget(
                iconName: 'close',
                color: theme.colorScheme.onSecondaryContainer,
                size: 16,
              ),
              onDeleted: () => onRemoveFilter(filter),
              backgroundColor: theme.colorScheme.secondaryContainer,
              labelStyle: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSecondaryContainer,
                fontWeight: FontWeight.w500,
              ),
              padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
              deleteButtonTooltipMessage: 'Remove filter',
            ),
          );
        },
      ),
    );
  }
}
