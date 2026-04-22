import 'dart:io' if (dart.library.io) 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// File attachment section widget
/// Supports multiple file formats, camera capture, and audio recording
class FileAttachmentSection extends StatefulWidget {
  final List<Map<String, dynamic>> attachedFiles;
  final int maxFileSize;
  final List<String> allowedFormats;
  final Function(Map<String, dynamic>) onFileAdded;
  final Function(int) onFileRemoved;

  const FileAttachmentSection({
    super.key,
    required this.attachedFiles,
    required this.maxFileSize,
    required this.allowedFormats,
    required this.onFileAdded,
    required this.onFileRemoved,
  });

  @override
  State<FileAttachmentSection> createState() => _FileAttachmentSectionState();
}

class _FileAttachmentSectionState extends State<FileAttachmentSection> {
  final ImagePicker _imagePicker = ImagePicker();
  bool _isRecording = false;
  AudioRecorder? _audioRecorder;
  DateTime? _recordingStartTime;

  @override
  void initState() {
    super.initState();
    _audioRecorder = AudioRecorder();
  }

  @override
  void dispose() {
    _audioRecorder?.dispose();
    super.dispose();
  }

  /// Request camera permission
  Future<bool> _requestCameraPermission() async {
    if (kIsWeb) return true;
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  /// Request microphone permission
  Future<bool> _requestMicrophonePermission() async {
    if (kIsWeb) return true;
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  /// Capture photo from camera
  Future<void> _capturePhoto() async {
    try {
      final hasPermission = await _requestCameraPermission();
      if (!hasPermission) {
        _showPermissionDeniedDialog('Camera');
        return;
      }

      final XFile? photo = await _imagePicker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (photo != null) {
        final fileSize = await photo.length();
        final fileSizeMB = fileSize / (1024 * 1024);

        if (fileSizeMB > widget.maxFileSize) {
          _showFileSizeError();
          return;
        }

        final file = {
          "name": photo.name,
          "path": photo.path,
          "size": fileSize,
          "type": "image",
          "uploadProgress": 1.0,
          "timestamp": DateTime.now(),
        };

        widget.onFileAdded(file);
      }
    } catch (e) {
      _showErrorDialog('Failed to capture photo. Please try again.');
    }
  }

  /// Pick image from gallery
  Future<void> _pickImage() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (image != null) {
        final fileSize = await image.length();
        final fileSizeMB = fileSize / (1024 * 1024);

        if (fileSizeMB > widget.maxFileSize) {
          _showFileSizeError();
          return;
        }

        final file = {
          "name": image.name,
          "path": image.path,
          "size": fileSize,
          "type": "image",
          "uploadProgress": 1.0,
          "timestamp": DateTime.now(),
        };

        widget.onFileAdded(file);
      }
    } catch (e) {
      _showErrorDialog('Failed to pick image. Please try again.');
    }
  }

  /// Pick document file
  Future<void> _pickDocument() async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: widget.allowedFormats,
      );

      if (result != null && result.files.isNotEmpty) {
        final pickedFile = result.files.first;
        final fileSize = pickedFile.size;
        final fileSizeMB = fileSize / (1024 * 1024);

        if (fileSizeMB > widget.maxFileSize) {
          _showFileSizeError();
          return;
        }

        final file = {
          "name": pickedFile.name,
          "path": kIsWeb ? null : pickedFile.path,
          "bytes": pickedFile.bytes,
          "size": fileSize,
          "type": _getFileType(pickedFile.extension ?? ''),
          "uploadProgress": 1.0,
          "timestamp": DateTime.now(),
        };

        widget.onFileAdded(file);
      }
    } catch (e) {
      _showErrorDialog('Failed to pick document. Please try again.');
    }
  }

  /// Start audio recording
  Future<void> _startRecording() async {
    try {
      final hasPermission = await _requestMicrophonePermission();
      if (!hasPermission) {
        _showPermissionDeniedDialog('Microphone');
        return;
      }

      if (await _audioRecorder!.hasPermission()) {
        setState(() {
          _isRecording = true;
          _recordingStartTime = DateTime.now();
        });

        if (kIsWeb) {
          await _audioRecorder!.start(
            const RecordConfig(encoder: AudioEncoder.wav),
            path: 'recording_${DateTime.now().millisecondsSinceEpoch}.wav',
          );
        } else {
          await _audioRecorder!.start(
            const RecordConfig(encoder: AudioEncoder.aacLc),
            path: 'recording_${DateTime.now().millisecondsSinceEpoch}.m4a',
          );
        }
      }
    } catch (e) {
      setState(() => _isRecording = false);
      _showErrorDialog('Failed to start recording. Please try again.');
    }
  }

  /// Stop audio recording
  Future<void> _stopRecording() async {
    try {
      final path = await _audioRecorder!.stop();

      if (path != null) {
        int fileSize = 0;
        if (!kIsWeb && await File(path).exists()) {
          fileSize = await File(path).length();
        } else {
          fileSize = 1024 * 100; // Estimate 100KB for web
        }

        final file = {
          "name": path.split('/').last,
          "path": path,
          "size": fileSize,
          "type": "audio",
          "uploadProgress": 1.0,
          "timestamp": DateTime.now(),
        };

        widget.onFileAdded(file);
      }

      setState(() {
        _isRecording = false;
        _recordingStartTime = null;
      });
    } catch (e) {
      setState(() => _isRecording = false);
      _showErrorDialog('Failed to stop recording. Please try again.');
    }
  }

  /// Get file type from extension
  String _getFileType(String extension) {
    final ext = extension.toLowerCase();
    if (['jpg', 'jpeg', 'png', 'gif'].contains(ext)) return 'image';
    if (['mp4', 'mov', 'avi'].contains(ext)) return 'video';
    if (['mp3', 'm4a', 'wav'].contains(ext)) return 'audio';
    return 'document';
  }

  /// Format file size
  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  /// Get file icon
  String _getFileIcon(String type) {
    switch (type) {
      case 'image':
        return 'image';
      case 'video':
        return 'videocam';
      case 'audio':
        return 'audiotrack';
      default:
        return 'description';
    }
  }

  /// Show permission denied dialog
  void _showPermissionDeniedDialog(String permission) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          '$permission Permission Required',
          style: theme.textTheme.titleLarge,
        ),
        content: Text(
          'Please grant $permission permission to use this feature.',
          style: theme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  /// Show file size error
  void _showFileSizeError() {
    _showErrorDialog(
      'File size exceeds ${widget.maxFileSize}MB limit. Please choose a smaller file.',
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

  /// Show attachment options
  void _showAttachmentOptions() {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(height: 2.h),
              Text('Add Attachment', style: theme.textTheme.titleLarge),
              SizedBox(height: 2.h),
              _buildOptionTile(
                context,
                icon: 'camera_alt',
                title: 'Take Photo',
                subtitle: 'Capture with camera',
                onTap: () {
                  Navigator.pop(context);
                  _capturePhoto();
                },
              ),
              _buildOptionTile(
                context,
                icon: 'photo_library',
                title: 'Choose from Gallery',
                subtitle: 'Select existing photo',
                onTap: () {
                  Navigator.pop(context);
                  _pickImage();
                },
              ),
              _buildOptionTile(
                context,
                icon: 'description',
                title: 'Upload Document',
                subtitle: 'PDF, DOC, TXT files',
                onTap: () {
                  Navigator.pop(context);
                  _pickDocument();
                },
              ),
              _buildOptionTile(
                context,
                icon: 'mic',
                title: 'Record Audio',
                subtitle: 'Voice recording',
                onTap: () {
                  Navigator.pop(context);
                  _startRecording();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build option tile
  Widget _buildOptionTile(
    BuildContext context, {
    required String icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: CustomIconWidget(
          iconName: icon,
          color: theme.colorScheme.primary,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        subtitle,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Text(
          'Attachments',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),

        SizedBox(height: 1.h),

        // Recording indicator
        if (_isRecording)
          Container(
            margin: EdgeInsets.only(bottom: 2.h),
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: theme.colorScheme.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colorScheme.error.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.error,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Recording...',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        _recordingStartTime != null
                            ? '${DateTime.now().difference(_recordingStartTime!).inSeconds}s'
                            : '0s',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: _stopRecording,
                  icon: CustomIconWidget(
                    iconName: 'stop',
                    color: theme.colorScheme.error,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),

        // Upload area
        InkWell(
          onTap: _showAttachmentOptions,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: theme.colorScheme.primary,
                width: 2,
                style: BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            width: double.infinity,
            padding: EdgeInsets.all(6.w),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: CustomIconWidget(
                    iconName: 'cloud_upload',
                    color: theme.colorScheme.primary,
                    size: 32,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Tap to add files',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  'Photos, documents, audio recordings',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  'Max ${widget.maxFileSize}MB per file',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Attached files list
        if (widget.attachedFiles.isNotEmpty) ...[
          SizedBox(height: 2.h),
          ...widget.attachedFiles.asMap().entries.map((entry) {
            final index = entry.key;
            final file = entry.value;

            return Container(
              margin: EdgeInsets.only(bottom: 2.h),
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.outline),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: CustomIconWidget(
                      iconName: _getFileIcon(file["type"] as String),
                      color: theme.colorScheme.primary,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          file["name"] as String,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _formatFileSize(file["size"] as int),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => widget.onFileRemoved(index),
                    icon: CustomIconWidget(
                      iconName: 'close',
                      color: theme.colorScheme.error,
                      size: 20,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ],
    );
  }
}
