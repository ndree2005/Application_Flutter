import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../widgets/custom_app_bar.dart';
import './widgets/assignment_details_card.dart';
import './widgets/file_attachment_section.dart';
import './widgets/submission_actions.dart';
import './widgets/text_editor_section.dart';

/// Assignment Submission Screen
/// Enables students to complete and submit coursework through mobile-optimized input methods
class AssignmentSubmission extends StatefulWidget {
  const AssignmentSubmission({super.key});

  @override
  State<AssignmentSubmission> createState() => _AssignmentSubmissionState();
}

class _AssignmentSubmissionState extends State<AssignmentSubmission> {
  final TextEditingController _textController = TextEditingController();
  final FocusNode _textFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  List<Map<String, dynamic>> _attachedFiles = [];
  bool _isSaving = false;
  bool _isSubmitting = false;
  int _wordCount = 0;
  DateTime? _lastAutoSave;

  // Mock assignment data
  final Map<String, dynamic> _assignmentData = {
    "id": "ASSIGN-2026-001",
    "title": "Mobile Application Development - Final Project Report",
    "course": "CS401 - Advanced Mobile Development",
    "dueDate": DateTime(2026, 1, 10, 23, 59),
    "instructions":
        """Submit a comprehensive report on your mobile application development project. The report should include:

1. Project Overview and Objectives
2. Technical Architecture and Design Decisions
3. Implementation Details and Code Samples
4. Testing Strategy and Results
5. Challenges Faced and Solutions
6. Future Enhancements and Conclusion

Please ensure your submission follows the academic writing guidelines and includes proper citations.""",
    "requirements": [
      "Minimum 2000 words",
      "PDF or DOCX format",
      "Include code samples and screenshots",
      "Proper citations and references",
      "Submit before deadline to avoid penalties",
    ],
    "maxFileSize": 10, // MB
    "allowedFormats": ["pdf", "docx", "doc", "txt", "jpg", "png", "mp4", "mp3"],
    "submissionType": "text_and_files",
  };

  @override
  void initState() {
    super.initState();
    _textController.addListener(_updateWordCount);
    _textFocusNode.addListener(_handleFocusChange);
    _loadDraft();
  }

  @override
  void dispose() {
    _textController.dispose();
    _textFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Load saved draft from local storage
  Future<void> _loadDraft() async {
    // Simulate loading draft
    await Future.delayed(const Duration(milliseconds: 500));
    // In real implementation, load from SharedPreferences or local database
  }

  /// Auto-save draft
  Future<void> _autoSaveDraft() async {
    if (_isSaving) return;

    setState(() => _isSaving = true);

    // Simulate auto-save
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      _isSaving = false;
      _lastAutoSave = DateTime.now();
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Draft saved at ${_formatTime(_lastAutoSave!)}'),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  /// Update word count
  void _updateWordCount() {
    final text = _textController.text.trim();
    final words = text.isEmpty ? 0 : text.split(RegExp(r'\s+')).length;
    setState(() => _wordCount = words);

    // Auto-save after 3 seconds of inactivity
    Future.delayed(const Duration(seconds: 3), () {
      if (_textController.text.isNotEmpty) {
        _autoSaveDraft();
      }
    });
  }

  /// Handle focus change for smart scrolling
  void _handleFocusChange() {
    if (_textFocusNode.hasFocus) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted && _scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  /// Add file attachment
  void _addFileAttachment(Map<String, dynamic> file) {
    setState(() {
      _attachedFiles.add(file);
    });
    _autoSaveDraft();
  }

  /// Remove file attachment
  void _removeFileAttachment(int index) {
    setState(() {
      _attachedFiles.removeAt(index);
    });
    _autoSaveDraft();
  }

  /// Save draft
  Future<void> _saveDraft() async {
    await _autoSaveDraft();
  }

  /// Submit assignment
  Future<void> _submitAssignment() async {
    // Validate submission
    if (_textController.text.trim().isEmpty && _attachedFiles.isEmpty) {
      _showErrorDialog('Please add content or attach files before submitting.');
      return;
    }

    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog();
    if (!confirmed) return;

    setState(() => _isSubmitting = true);

    try {
      // Simulate submission
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        _showSuccessDialog();
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog('Submission failed. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  /// Show confirmation dialog
  Future<bool> _showConfirmationDialog() async {
    final theme = Theme.of(context);
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(
              'Submit Assignment?',
              style: theme.textTheme.titleLarge,
            ),
            content: Text(
              'Once submitted, you cannot make changes. Are you sure you want to submit?',
              style: theme.textTheme.bodyMedium,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Submit'),
              ),
            ],
          ),
        ) ??
        false;
  }

  /// Show success dialog
  void _showSuccessDialog() {
    final theme = Theme.of(context);
    final submissionTime = DateTime.now();
    final receiptNumber = 'RCP-${submissionTime.millisecondsSinceEpoch}';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.check_circle,
              color: theme.colorScheme.tertiary,
              size: 32,
            ),
            const SizedBox(width: 12),
            Text('Submitted!', style: theme.textTheme.titleLarge),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your assignment has been submitted successfully.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            _buildInfoRow(
              theme,
              'Submission Time:',
              _formatDateTime(submissionTime),
            ),
            const SizedBox(height: 8),
            _buildInfoRow(theme, 'Receipt Number:', receiptNumber),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.tertiary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 20,
                    color: theme.colorScheme.tertiary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'You will receive a confirmation email shortly.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.tertiary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/student-dashboard');
            },
            child: const Text('Back to Dashboard'),
          ),
        ],
      ),
    );
  }

  /// Show error dialog
  void _showErrorDialog(String message) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.error_outline, color: theme.colorScheme.error, size: 32),
            const SizedBox(width: 12),
            Text('Error', style: theme.textTheme.titleLarge),
          ],
        ),
        content: Text(message, style: theme.textTheme.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  /// Build info row
  Widget _buildInfoRow(ThemeData theme, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 35.w,
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  /// Format time
  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  /// Format date time
  String _formatDateTime(DateTime dateTime) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year} at ${_formatTime(dateTime)}';
  }

  /// Calculate time remaining
  String _calculateTimeRemaining() {
    final now = DateTime.now();
    final dueDate = _assignmentData["dueDate"] as DateTime;
    final difference = dueDate.difference(now);

    if (difference.isNegative) {
      return 'Overdue';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    if (days > 0) {
      return '$days day${days > 1 ? 's' : ''} ${hours}h remaining';
    } else if (hours > 0) {
      final minutes = difference.inMinutes % 60;
      return '$hours hour${hours > 1 ? 's' : ''} ${minutes}m remaining';
    } else {
      final minutes = difference.inMinutes;
      return '$minutes minute${minutes > 1 ? 's' : ''} remaining';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar.detail(
        title: 'Submit Assignment',
        onBackPressed: () => Navigator.pop(context),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Main content
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Assignment details card
                    AssignmentDetailsCard(
                      assignmentData: _assignmentData,
                      timeRemaining: _calculateTimeRemaining(),
                    ),

                    SizedBox(height: 3.h),

                    // Text editor section
                    TextEditorSection(
                      controller: _textController,
                      focusNode: _textFocusNode,
                      wordCount: _wordCount,
                      minWords: 2000,
                    ),

                    SizedBox(height: 3.h),

                    // File attachment section
                    FileAttachmentSection(
                      attachedFiles: _attachedFiles,
                      maxFileSize: (_assignmentData["maxFileSize"] as int),
                      allowedFormats:
                          (_assignmentData["allowedFormats"] as List)
                              .cast<String>(),
                      onFileAdded: _addFileAttachment,
                      onFileRemoved: _removeFileAttachment,
                    ),

                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            ),

            // Submission actions
            SubmissionActions(
              isSaving: _isSaving,
              isSubmitting: _isSubmitting,
              lastAutoSave: _lastAutoSave,
              onSaveDraft: _saveDraft,
              onSubmit: _submitAssignment,
            ),
          ],
        ),
      ),
    );
  }
}
