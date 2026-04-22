import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class PersonalInformationForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final String selectedCampus;
  final ValueChanged<String> onCampusChanged;
  final VoidCallback onFieldChanged;

  const PersonalInformationForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.selectedCampus,
    required this.onCampusChanged,
    required this.onFieldChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Personal Information', style: theme.textTheme.titleLarge),
        SizedBox(height: 2.h),

        // Name Field
        TextFormField(
          controller: nameController,
          decoration: InputDecoration(
            labelText: 'Full Name',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'person',
                color: theme.colorScheme.onSurfaceVariant,
                size: 24,
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your name';
            }
            if (value.length < 2) {
              return 'Name must be at least 2 characters';
            }
            return null;
          },
          onChanged: (_) => onFieldChanged(),
        ),

        SizedBox(height: 2.h),

        // Email Field
        TextFormField(
          controller: emailController,
          decoration: InputDecoration(
            labelText: 'Email',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'email',
                color: theme.colorScheme.onSurfaceVariant,
                size: 24,
              ),
            ),
          ),
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your email';
            }
            final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
            if (!emailRegex.hasMatch(value)) {
              return 'Please enter a valid email';
            }
            return null;
          },
          onChanged: (_) => onFieldChanged(),
        ),

        SizedBox(height: 2.h),

        // Phone Field
        TextFormField(
          controller: phoneController,
          decoration: InputDecoration(
            labelText: 'Phone Number',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'phone',
                color: theme.colorScheme.onSurfaceVariant,
                size: 24,
              ),
            ),
          ),
          keyboardType: TextInputType.phone,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your phone number';
            }
            final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]+$');
            if (!phoneRegex.hasMatch(value)) {
              return 'Please enter a valid phone number';
            }
            return null;
          },
          onChanged: (_) => onFieldChanged(),
        ),

        SizedBox(height: 2.h),

        // Campus Selector
        DropdownButtonFormField<String>(
          initialValue: selectedCampus,
          decoration: InputDecoration(
            labelText: 'Campus Affiliation',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'school',
                color: theme.colorScheme.onSurfaceVariant,
                size: 24,
              ),
            ),
          ),
          items: const [
            DropdownMenuItem(value: 'Main Campus', child: Text('Main Campus')),
            DropdownMenuItem(
              value: 'North Campus',
              child: Text('North Campus'),
            ),
            DropdownMenuItem(
              value: 'South Campus',
              child: Text('South Campus'),
            ),
            DropdownMenuItem(value: 'East Campus', child: Text('East Campus')),
            DropdownMenuItem(value: 'West Campus', child: Text('West Campus')),
          ],
          onChanged: (value) {
            if (value != null) {
              onCampusChanged(value);
            }
          },
        ),
      ],
    );
  }
}
