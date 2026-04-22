import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Text editor section widget
/// Provides text input with formatting toolbar and word count
class TextEditorSection extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final int wordCount;
  final int minWords;

  const TextEditorSection({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.wordCount,
    required this.minWords,
  });

  @override
  State<TextEditorSection> createState() => _TextEditorSectionState();
}

class _TextEditorSectionState extends State<TextEditorSection> {
  bool _isBold = false;
  bool _isItalic = false;
  bool _isUnderline = false;

  /// Apply text formatting
  void _applyFormatting(String format) {
    final text = widget.controller.text;
    final selection = widget.controller.selection;

    if (selection.start == selection.end) {
      // No text selected, toggle format state
      setState(() {
        if (format == 'bold') _isBold = !_isBold;
        if (format == 'italic') _isItalic = !_isItalic;
        if (format == 'underline') _isUnderline = !_isUnderline;
      });
      return;
    }

    // Text selected, apply formatting markers
    final selectedText = text.substring(selection.start, selection.end);
    String formattedText = selectedText;

    if (format == 'bold') {
      formattedText = '**$selectedText**';
    } else if (format == 'italic') {
      formattedText = '*$selectedText*';
    } else if (format == 'underline') {
      formattedText = '_${selectedText}_';
    }

    final newText = text.replaceRange(
      selection.start,
      selection.end,
      formattedText,
    );
    widget.controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(
        offset: selection.start + formattedText.length,
      ),
    );
  }

  /// Insert list
  void _insertList(String type) {
    final text = widget.controller.text;
    final selection = widget.controller.selection;

    final listMarker = type == 'bullet' ? '• ' : '1. ';
    final newText =
        text.substring(0, selection.start) +
        '\n$listMarker' +
        text.substring(selection.end);

    widget.controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(
        offset: selection.start + listMarker.length + 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = widget.wordCount / widget.minWords;
    final isComplete = progress >= 1.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Your Response',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),
              decoration: BoxDecoration(
                color: isComplete
                    ? theme.colorScheme.tertiary.withValues(alpha: 0.1)
                    : theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isComplete
                      ? theme.colorScheme.tertiary
                      : theme.colorScheme.outline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isComplete)
                    Padding(
                      padding: EdgeInsets.only(right: 1.w),
                      child: CustomIconWidget(
                        iconName: 'check_circle',
                        color: theme.colorScheme.tertiary,
                        size: 16,
                      ),
                    ),
                  Text(
                    '${widget.wordCount} / ${widget.minWords} words',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isComplete
                          ? theme.colorScheme.tertiary
                          : theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        SizedBox(height: 1.h),

        // Formatting toolbar
        Container(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            border: Border.all(color: theme.colorScheme.outline),
          ),
          child: Row(
            children: [
              _buildToolbarButton(
                context,
                icon: 'format_bold',
                isActive: _isBold,
                onTap: () => _applyFormatting('bold'),
              ),
              SizedBox(width: 2.w),
              _buildToolbarButton(
                context,
                icon: 'format_italic',
                isActive: _isItalic,
                onTap: () => _applyFormatting('italic'),
              ),
              SizedBox(width: 2.w),
              _buildToolbarButton(
                context,
                icon: 'format_underlined',
                isActive: _isUnderline,
                onTap: () => _applyFormatting('underline'),
              ),
              SizedBox(width: 4.w),
              Container(width: 1, height: 24, color: theme.colorScheme.outline),
              SizedBox(width: 4.w),
              _buildToolbarButton(
                context,
                icon: 'format_list_bulleted',
                onTap: () => _insertList('bullet'),
              ),
              SizedBox(width: 2.w),
              _buildToolbarButton(
                context,
                icon: 'format_list_numbered',
                onTap: () => _insertList('numbered'),
              ),
            ],
          ),
        ),

        // Text input field
        Container(
          constraints: BoxConstraints(minHeight: 30.h, maxHeight: 50.h),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(8),
            ),
            border: Border.all(color: theme.colorScheme.outline),
          ),
          child: TextField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            maxLines: null,
            style: theme.textTheme.bodyMedium,
            decoration: InputDecoration(
              hintText: 'Start typing your response here...',
              hintStyle: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant.withValues(
                  alpha: 0.5,
                ),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(4.w),
            ),
          ),
        ),

        SizedBox(height: 1.h),

        // Progress indicator
        if (!isComplete)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  minHeight: 6,
                  backgroundColor: theme.colorScheme.outline.withValues(
                    alpha: 0.2,
                  ),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    theme.colorScheme.primary,
                  ),
                ),
              ),
              SizedBox(height: 0.5.h),
              Text(
                '${(progress * 100).toInt()}% complete',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
      ],
    );
  }

  /// Build toolbar button
  Widget _buildToolbarButton(
    BuildContext context, {
    required String icon,
    bool isActive = false,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: isActive
              ? theme.colorScheme.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: CustomIconWidget(
          iconName: icon,
          color: isActive
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurfaceVariant,
          size: 20,
        ),
      ),
    );
  }
}
