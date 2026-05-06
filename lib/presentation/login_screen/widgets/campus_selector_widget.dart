import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Campus selector dropdown widget for multi-campus users
class CampusSelectorWidget extends StatelessWidget {
  final String? selectedCampus;
  final ValueChanged<String?> onCampusChanged;
  final bool isEnabled;

  const CampusSelectorWidget({
    super.key,
    required this.selectedCampus,
    required this.onCampusChanged,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, String>> campuses = [
      {'id': 'main', 'name': 'Main Campus'},
      {'id': 'north', 'name': 'North Campus'},
      {'id': 'south', 'name': 'South Campus'},
      {'id': 'east', 'name': 'East Campus'},
      {'id': 'west', 'name': 'West Campus'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.colorScheme.outline),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedCampus,
          hint: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'school',
                  color: theme.colorScheme.onSurfaceVariant,
                  size: 5.w,
                ),
                SizedBox(width: 3.w),
                Text(
                  'Select Campus',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          isExpanded: true,
          icon: Padding(
            padding: EdgeInsets.only(right: 4.w, left: 4.w),
            child: CustomIconWidget(
              iconName: 'arrow_drop_down',
              color: theme.colorScheme.onSurfaceVariant,
              size: 6.w,
            ),
          ),
          items: campuses.map((campus) {
            return DropdownMenuItem<String>(
              value: campus['id'],
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'school',
                      color: theme.colorScheme.primary,
                      size: 5.w,
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: Text(
                        campus['name']!,
                        style: theme.textTheme.bodyMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          onChanged: isEnabled ? onCampusChanged : null,
          dropdownColor: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
