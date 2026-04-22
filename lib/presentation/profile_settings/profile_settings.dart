import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/academic_details_section.dart';
import './widgets/app_settings_section.dart';
import './widgets/connected_accounts_section.dart';
import './widgets/help_section.dart';
import './widgets/learning_preferences_section.dart';
import './widgets/notification_preferences_section.dart';
import './widgets/personal_information_form.dart';
import './widgets/privacy_settings_section.dart';
import './widgets/profile_photo_section.dart';
import './widgets/security_section.dart';
import './widgets/storage_management_section.dart';

class ProfileSettings extends StatefulWidget {
  const ProfileSettings({super.key});

  @override
  State<ProfileSettings> createState() => _ProfileSettingsState();
}

class _ProfileSettingsState extends State<ProfileSettings> {
  final _formKey = GlobalKey<FormState>();
  bool _hasUnsavedChanges = false;

  // Form controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  // Profile data
  String? _profileImagePath;
  String _selectedCampus = 'Main Campus';

  // Notification preferences
  bool _pushNotifications = true;
  bool _emailUpdates = true;
  bool _smsAlerts = false;

  // Privacy settings
  bool _profileVisible = true;
  bool _activitySharing = false;
  bool _dataCollection = true;

  // Learning preferences
  double _playbackSpeed = 1.0;
  String _subtitleLanguage = 'English';
  String _downloadQuality = 'High';
  double _offlineStorageLimit = 5.0; // GB

  // App settings
  String _themeMode = 'Auto';
  String _appLanguage = 'English';

  // Security
  bool _twoFactorEnabled = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    // Load mock user data
    _nameController.text = 'Sarah Johnson';
    _emailController.text = 'sarah.johnson@university.edu';
    _phoneController.text = '+1 (555) 123-4567';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _markAsChanged() {
    if (!_hasUnsavedChanges) {
      setState(() => _hasUnsavedChanges = true);
    }
  }

  Future<bool> _onWillPop() async {
    if (!_hasUnsavedChanges) return true;

    final shouldPop = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Unsaved Changes'),
        content: const Text(
          'You have unsaved changes. Do you want to discard them?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Discard'),
          ),
        ],
      ),
    );

    return shouldPop ?? false;
  }

  void _saveChanges() {
    if (_formKey.currentState?.validate() ?? false) {
      // Save changes logic
      setState(() => _hasUnsavedChanges = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile settings saved successfully'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login-screen');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PopScope(
      canPop: !_hasUnsavedChanges,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop && _hasUnsavedChanges) {
          final shouldPop = await _onWillPop();
          if (shouldPop && context.mounted) {
            Navigator.pop(context);
          }
        }
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: CustomAppBar.standard(
          title: 'Profile',
          actions: [
            if (_hasUnsavedChanges)
              TextButton(
                onPressed: _saveChanges,
                child: Text(
                  'Save',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
          ],
        ),
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Photo Section
                  ProfilePhotoSection(
                    profileImagePath: _profileImagePath,
                    onImageChanged: (path) {
                      setState(() => _profileImagePath = path);
                      _markAsChanged();
                    },
                  ),

                  SizedBox(height: 3.h),

                  // Personal Information
                  PersonalInformationForm(
                    nameController: _nameController,
                    emailController: _emailController,
                    phoneController: _phoneController,
                    selectedCampus: _selectedCampus,
                    onCampusChanged: (value) {
                      setState(() => _selectedCampus = value);
                      _markAsChanged();
                    },
                    onFieldChanged: _markAsChanged,
                  ),

                  SizedBox(height: 3.h),

                  // Academic Details
                  const AcademicDetailsSection(),

                  SizedBox(height: 3.h),

                  // Notification Preferences
                  NotificationPreferencesSection(
                    pushNotifications: _pushNotifications,
                    emailUpdates: _emailUpdates,
                    smsAlerts: _smsAlerts,
                    onPushChanged: (value) {
                      setState(() => _pushNotifications = value);
                      _markAsChanged();
                    },
                    onEmailChanged: (value) {
                      setState(() => _emailUpdates = value);
                      _markAsChanged();
                    },
                    onSmsChanged: (value) {
                      setState(() => _smsAlerts = value);
                      _markAsChanged();
                    },
                  ),

                  SizedBox(height: 3.h),

                  // Privacy Settings
                  PrivacySettingsSection(
                    profileVisible: _profileVisible,
                    activitySharing: _activitySharing,
                    dataCollection: _dataCollection,
                    onProfileVisibleChanged: (value) {
                      setState(() => _profileVisible = value);
                      _markAsChanged();
                    },
                    onActivitySharingChanged: (value) {
                      setState(() => _activitySharing = value);
                      _markAsChanged();
                    },
                    onDataCollectionChanged: (value) {
                      setState(() => _dataCollection = value);
                      _markAsChanged();
                    },
                  ),

                  SizedBox(height: 3.h),

                  // Learning Preferences
                  LearningPreferencesSection(
                    playbackSpeed: _playbackSpeed,
                    subtitleLanguage: _subtitleLanguage,
                    downloadQuality: _downloadQuality,
                    offlineStorageLimit: _offlineStorageLimit,
                    onPlaybackSpeedChanged: (value) {
                      setState(() => _playbackSpeed = value);
                      _markAsChanged();
                    },
                    onSubtitleLanguageChanged: (value) {
                      setState(() => _subtitleLanguage = value);
                      _markAsChanged();
                    },
                    onDownloadQualityChanged: (value) {
                      setState(() => _downloadQuality = value);
                      _markAsChanged();
                    },
                    onStorageLimitChanged: (value) {
                      setState(() => _offlineStorageLimit = value);
                      _markAsChanged();
                    },
                  ),

                  SizedBox(height: 3.h),

                  // App Settings
                  AppSettingsSection(
                    themeMode: _themeMode,
                    appLanguage: _appLanguage,
                    onThemeModeChanged: (value) {
                      setState(() => _themeMode = value);
                      _markAsChanged();
                    },
                    onLanguageChanged: (value) {
                      setState(() => _appLanguage = value);
                      _markAsChanged();
                    },
                  ),

                  SizedBox(height: 3.h),

                  // Security Section
                  SecuritySection(
                    twoFactorEnabled: _twoFactorEnabled,
                    onTwoFactorChanged: (value) {
                      setState(() => _twoFactorEnabled = value);
                      _markAsChanged();
                    },
                  ),

                  SizedBox(height: 3.h),

                  // Connected Accounts
                  const ConnectedAccountsSection(),

                  SizedBox(height: 3.h),

                  // Storage Management
                  const StorageManagementSection(),

                  SizedBox(height: 3.h),

                  // Help Section
                  const HelpSection(),

                  SizedBox(height: 3.h),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _showLogoutConfirmation,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.error,
                        foregroundColor: theme.colorScheme.onError,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                      ),
                      child: const Text('Logout'),
                    ),
                  ),

                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: const CustomBottomBar(
          currentItem: BottomBarItem.profile,
        ),
      ),
    );
  }
}
