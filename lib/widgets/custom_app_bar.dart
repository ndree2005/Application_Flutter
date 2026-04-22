import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// App bar variant types
enum AppBarVariant {
  /// Standard app bar with title and actions
  standard,

  /// App bar with search functionality
  search,

  /// App bar with back button and title
  detail,

  /// Transparent app bar for overlays
  transparent,
}

/// Custom app bar widget for Spada Learning application
/// Implements clean, minimal design with contextual functionality
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// App bar variant type
  final AppBarVariant variant;

  /// Title text (required for standard and detail variants)
  final String? title;

  /// Subtitle text (optional)
  final String? subtitle;

  /// Leading widget (overrides default back button)
  final Widget? leading;

  /// Action widgets
  final List<Widget>? actions;

  /// Search query callback (for search variant)
  final ValueChanged<String>? onSearchChanged;

  /// Search submit callback (for search variant)
  final ValueChanged<String>? onSearchSubmitted;

  /// Initial search query (for search variant)
  final String? initialSearchQuery;

  /// Whether to show back button
  final bool showBackButton;

  /// Custom back button callback
  final VoidCallback? onBackPressed;

  /// Whether app bar is elevated
  final bool elevated;

  /// Background color override
  final Color? backgroundColor;

  /// Foreground color override
  final Color? foregroundColor;

  const CustomAppBar({
    super.key,
    this.variant = AppBarVariant.standard,
    this.title,
    this.subtitle,
    this.leading,
    this.actions,
    this.onSearchChanged,
    this.onSearchSubmitted,
    this.initialSearchQuery,
    this.showBackButton = false,
    this.onBackPressed,
    this.elevated = false,
    this.backgroundColor,
    this.foregroundColor,
  });

  /// Standard app bar constructor
  factory CustomAppBar.standard({
    Key? key,
    required String title,
    String? subtitle,
    Widget? leading,
    List<Widget>? actions,
    bool showBackButton = false,
    VoidCallback? onBackPressed,
    bool elevated = false,
    Color? backgroundColor,
    Color? foregroundColor,
  }) {
    return CustomAppBar(
      key: key,
      variant: AppBarVariant.standard,
      title: title,
      subtitle: subtitle,
      leading: leading,
      actions: actions,
      showBackButton: showBackButton,
      onBackPressed: onBackPressed,
      elevated: elevated,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
    );
  }

  /// Search app bar constructor
  factory CustomAppBar.search({
    Key? key,
    String? initialSearchQuery,
    ValueChanged<String>? onSearchChanged,
    ValueChanged<String>? onSearchSubmitted,
    List<Widget>? actions,
    Color? backgroundColor,
    Color? foregroundColor,
  }) {
    return CustomAppBar(
      key: key,
      variant: AppBarVariant.search,
      initialSearchQuery: initialSearchQuery,
      onSearchChanged: onSearchChanged,
      onSearchSubmitted: onSearchSubmitted,
      actions: actions,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
    );
  }

  /// Detail app bar constructor
  factory CustomAppBar.detail({
    Key? key,
    required String title,
    String? subtitle,
    List<Widget>? actions,
    VoidCallback? onBackPressed,
    bool elevated = false,
    Color? backgroundColor,
    Color? foregroundColor,
  }) {
    return CustomAppBar(
      key: key,
      variant: AppBarVariant.detail,
      title: title,
      subtitle: subtitle,
      actions: actions,
      showBackButton: true,
      onBackPressed: onBackPressed,
      elevated: elevated,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
    );
  }

  /// Transparent app bar constructor
  factory CustomAppBar.transparent({
    Key? key,
    Widget? leading,
    List<Widget>? actions,
    bool showBackButton = true,
    VoidCallback? onBackPressed,
    Color? foregroundColor,
  }) {
    return CustomAppBar(
      key: key,
      variant: AppBarVariant.transparent,
      leading: leading,
      actions: actions,
      showBackButton: showBackButton,
      onBackPressed: onBackPressed,
      backgroundColor: Colors.transparent,
      foregroundColor: foregroundColor,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  /// Build leading widget
  Widget? _buildLeading(BuildContext context) {
    if (leading != null) return leading;

    if (showBackButton || variant == AppBarVariant.detail) {
      return IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          if (onBackPressed != null) {
            onBackPressed!();
          } else {
            Navigator.of(context).pop();
          }
        },
        tooltip: 'Back',
      );
    }

    return null;
  }

  /// Build title widget
  Widget? _buildTitle(BuildContext context, ThemeData theme) {
    if (variant == AppBarVariant.search) {
      return _SearchField(
        initialQuery: initialSearchQuery,
        onChanged: onSearchChanged,
        onSubmitted: onSearchSubmitted,
        foregroundColor: foregroundColor,
      );
    }

    if (title == null) return null;

    if (subtitle != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title!,
            style: theme.appBarTheme.titleTextStyle?.copyWith(
              color: foregroundColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle!,
            style: theme.textTheme.bodySmall?.copyWith(
              color:
                  foregroundColor?.withValues(alpha: 0.7) ??
                  theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ],
      );
    }

    return Text(
      title!,
      style: theme.appBarTheme.titleTextStyle?.copyWith(color: foregroundColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isTransparent = variant == AppBarVariant.transparent;

    return AppBar(
      leading: _buildLeading(context),
      title: _buildTitle(context, theme),
      actions: actions,
      backgroundColor:
          backgroundColor ??
          (isTransparent
              ? Colors.transparent
              : theme.appBarTheme.backgroundColor),
      foregroundColor: foregroundColor ?? theme.appBarTheme.foregroundColor,
      elevation: isTransparent ? 0 : (elevated ? 4 : 0),
      scrolledUnderElevation: isTransparent ? 0 : (elevated ? 4 : 1),
      systemOverlayStyle: isTransparent
          ? SystemUiOverlayStyle.light
          : (theme.brightness == Brightness.light
                ? SystemUiOverlayStyle.dark
                : SystemUiOverlayStyle.light),
      centerTitle: variant == AppBarVariant.detail,
    );
  }
}

/// Internal search field widget
class _SearchField extends StatefulWidget {
  final String? initialQuery;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Color? foregroundColor;

  const _SearchField({
    this.initialQuery,
    this.onChanged,
    this.onSubmitted,
    this.foregroundColor,
  });

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery);
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final foregroundColor =
        widget.foregroundColor ?? theme.colorScheme.onSurface;

    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        style: theme.textTheme.bodyMedium?.copyWith(color: foregroundColor),
        decoration: InputDecoration(
          hintText: 'Search courses, lectures...',
          hintStyle: theme.textTheme.bodyMedium?.copyWith(
            color: foregroundColor.withValues(alpha: 0.5),
          ),
          prefixIcon: Icon(
            Icons.search,
            size: 20,
            color: foregroundColor.withValues(alpha: 0.7),
          ),
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.clear,
                    size: 20,
                    color: foregroundColor.withValues(alpha: 0.7),
                  ),
                  onPressed: () {
                    _controller.clear();
                    widget.onChanged?.call('');
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          isDense: true,
        ),
        onChanged: (value) {
          setState(() {});
          widget.onChanged?.call(value);
        },
        onSubmitted: widget.onSubmitted,
        textInputAction: TextInputAction.search,
      ),
    );
  }
}
