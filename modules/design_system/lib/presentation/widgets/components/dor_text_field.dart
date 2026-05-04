import 'package:core/utils/do_nothing.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/style/app_colors.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/style/design_system.dart';
import 'package:design_system/style/spacing.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum DorTextFieldErrorDisplayMode { always, onlyWhenFocused, onlyWhenUnfocused }

/// A Design System text field implementation that supports various customization options.
///
/// The `DorTextField` class provides a customizable text field with support for labels, hints, helpers, errors, and icons.
/// It also supports password fields with a toggle for showing/hiding the password.
class DorTextField extends StatefulWidget {
  /// The controller for the text field.
  ///
  /// If not provided, a default controller will be used.
  /// When providing a custom controller, it's your responsibility to dispose of it.
  final TextEditingController? controller;

  /// Whether the text field is enabled.
  ///
  /// Defaults to [true].
  final bool enabled;

  /// The focus node for the text field.
  ///
  /// If not provided, a default focus node will be used.
  /// When providing a custom focus node, it's your responsibility to dispose of it.
  final FocusNode? focusNode;

  /// The type of keyboard to use for editing the text.
  final TextInputType? keyboardType;

  /// The type of action button to use for the keyboard.
  final TextInputAction? textInputAction;

  /// The autofill hints for the text field.
  final List<String>? autofillHints;

  /// The input formatters for the text field.
  final List<TextInputFormatter>? inputFormatters;

  /// The mode for displaying the error message.
  ///
  /// Defaults to `DorTextFieldErrorDisplayMode.onlyWhenUnfocused`.
  final DorTextFieldErrorDisplayMode errorDisplayMode;

  /// Whether the text field is a password field.
  ///
  /// Setting to [true] will hide the text and show a toggle button to show/hide the password.
  ///
  /// Defaults to [false].
  final bool isPassword;

  /// The label for the text field.
  final String? label;

  /// The style for the label text.
  ///
  /// Defaults to [bodySmall] colored according to field state.
  final TextStyle? labelStyle;

  /// The helper text for the text field.
  final String? helper;

  /// The style for the helper text.
  ///
  /// Defaults to [bodySmall] colored according to field state.
  final TextStyle? helperStyle;

  /// The error message for the text field.
  final String? error;

  /// The style for the error text.
  ///
  /// Defaults to [bodySmall] colored according to field state.
  final TextStyle? errorStyle;

  /// The hint text for the text field.
  final String? hint;

  /// The style for the hint text.
  ///
  /// Defaults to [bodySmall] colored according to field state.
  final TextStyle? hintStyle;

  /// The style for the text field.
  final TextStyle? style;

  /// The icon to display at the start of the text field.
  final String? prefixIcon;

  /// The color for the prefix icon.
  final Color? prefixIconColor;

  /// The icon to display at the end of the text field.
  ///
  /// If the text field is a password field, this will be the show/hide password icon.
  final String? suffixIcon;

  /// The color for the suffix icon.
  final Color? suffixIconColor;

  /// The border to display when the text field is enabled.
  final InputBorder? enabledBorder;

  /// The border to display when the text field is focused.
  final InputBorder? focusedBorder;

  /// The border to display when the text field has an error.
  final InputBorder? errorBorder;

  /// The border to display when the text field is disabled.
  final InputBorder? disabledBorder;

  /// The border to display when the text field is focused and has an error.
  final InputBorder? focusedErrorBorder;

  /// Called when the user submits the text field via system keyboard.
  final ValueChanged<String>? onSubmitted;

  /// Whether to preserve error state on the field, but hide the error message. Defaults to [false].
  final bool hideErrorMessage;

  /// Called when the focus state of the text field changes.
  final void Function(bool)? onFocusChange;

  /// Called when the text in the text field changes.
  final void Function(String)? onChanged;

  /// The text capitalization style for the text field.
  final TextCapitalization? textCapitalization;

  /// The minimum number of lines for the text field.
  final int? minLines;

  /// The maximum number of lines for the text field.
  final int? maxLines;

  /// Whether to hide the label visually while keeping it for accessibility.
  ///
  /// When true, the label will not be displayed on screen but will still be
  /// announced by screen readers. Defaults to `false`.
  final bool hideLabelVisually;

  const DorTextField({
    super.key,
    this.controller,
    this.enabled = true,
    this.focusNode,
    this.label,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
    this.errorDisplayMode = DorTextFieldErrorDisplayMode.onlyWhenUnfocused,
    this.isPassword = false,
    this.labelStyle,
    this.helper,
    this.helperStyle,
    this.error,
    this.errorStyle,
    this.hint,
    this.hintStyle,
    this.style,
    this.prefixIcon,
    this.prefixIconColor,
    this.suffixIcon,
    this.suffixIconColor,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.disabledBorder,
    this.focusedErrorBorder,
    this.onSubmitted,
    this.hideErrorMessage = false,
    this.onFocusChange,
    this.onChanged,
    this.textCapitalization,
    this.minLines,
    this.maxLines,
    this.hideLabelVisually = false,
  }) : assert(!(prefixIconColor != null && prefixIcon == null), "There's nothing to color"),
       assert(!(suffixIconColor != null && suffixIcon == null), "There's nothing to color"),
       assert(
         isPassword && suffixIcon == null || !isPassword,
         "Password field has show/hide icon button added in place of [suffixIcon]",
       );

  @override
  State<DorTextField> createState() => _DorTextFieldState();
}

class _DorTextFieldState extends State<DorTextField> {
  late FocusNode _focusNode;
  late bool _obscureText = widget.isPassword;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _onFocusChange() {
    if (!mounted) {
      return;
    }
    widget.onFocusChange?.call(_focusNode.hasFocus);
    setState(doNothing);
  }

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    final AppTypography typography = context.typography;
    final DesignSystem designSystem = context.designSystem;
    final Spacing spacing = context.spacing;
    final bool showError = switch ((widget.errorDisplayMode, _focusNode.hasFocus)) {
      (DorTextFieldErrorDisplayMode.always, _) ||
      (DorTextFieldErrorDisplayMode.onlyWhenFocused, true) ||
      (DorTextFieldErrorDisplayMode.onlyWhenUnfocused, false) => true,
      _ => false,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (widget.label != null && !widget.hideLabelVisually)
          Padding(
            padding: EdgeInsetsDirectional.only(bottom: spacing.xxs),
            child: ExcludeSemantics(
              child: Text(
                widget.label ?? "",
                style:
                    widget.labelStyle ??
                    typography.bodySmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: widget.enabled ? colors.neutral.shade0 : colors.neutral.shade0.withValues(alpha: 0.32),
                    ),
              ),
            ),
          ),
        Semantics(
          label: widget.label,
          textField: true,
          enabled: widget.enabled,
          obscured: widget.isPassword && _obscureText,
          child: TextField(
          minLines: widget.minLines,
          maxLines: widget.isPassword ? 1 : widget.maxLines,
          enabled: widget.enabled,
          focusNode: _focusNode,
          controller: widget.controller,
          onSubmitted: widget.onSubmitted,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          autofillHints: widget.autofillHints,
          inputFormatters: widget.inputFormatters,
          obscureText: widget.isPassword ? _obscureText : false,
          decoration: InputDecoration(
            filled: true,
            fillColor: widget.enabled
                ? showError && widget.error != null
                      ? colors.error.withValues(alpha: 0.04)
                      : _focusNode.hasFocus
                      ? colors.neutral.shade99
                      : colors.neutral.shade0.withValues(alpha: 0.04)
                : colors.neutral.withValues(alpha: 0.04),
            prefix: widget.prefixIcon == null ? SizedBox(width: spacing.s) : null,
            contentPadding: EdgeInsetsDirectional.only(
              start: spacing.zero,
              bottom: spacing.s,
              top: spacing.s,
            ),
            helperText: widget.helper,
            helperMaxLines: 2,
            helperStyle:
                widget.helperStyle ??
                typography.bodySmall.colored(switch ((
                  widget.enabled,
                  widget.error != null && showError,
                  _focusNode.hasFocus,
                )) {
                  (false, _, _) => colors.neutral.shade0.withValues(alpha: 0.32),
                  (true, true, _) => colors.error.shade60,
                  (true, false, true) => colors.neutral.shade20,
                  (true, false, false) => colors.neutral.shade20,
                }),
            error: showError && widget.error != null
                ? Row(
                    children: <Widget>[
                      SvgPicture.asset(
                        Assets.images.svg.icons.error,
                        height: spacing.sm,
                        width: spacing.sm,
                        colorFilter: ColorFilter.mode(
                          colors.error,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: spacing.xxs),
                      Expanded(
                        child: Text(
                          widget.error ?? "",
                          style: widget.errorStyle ??
                              typography.bodySmall
                                  .error(context)
                                  .copyWith(fontSize: widget.hideErrorMessage ? context.spacing.zero : null),
                          softWrap: true,
                        ),
                      ),
                    ],
                  )
                : null,
            hintText: widget.hint,
            hintStyle:
                widget.hintStyle ??
                typography.bodyLarge.colored(switch ((
                  widget.enabled,
                  widget.error != null && showError,
                  _focusNode.hasFocus,
                )) {
                  (false, _, _) => colors.neutral.shade0.withValues(alpha: 0.32),
                  (true, _, _) => colors.neutral.shade40,
                }),
            enabledBorder:
                widget.enabledBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(designSystem.dorTextFieldBorderRadius),
                  borderSide: BorderSide(
                    color: colors.secondary.shade40,
                    width: designSystem.dorTextFieldUnfocusedBorderWidth,
                  ),
                ),
            focusedBorder:
                widget.focusedBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(designSystem.dorTextFieldBorderRadius),
                  borderSide: BorderSide(color: colors.primary, width: designSystem.dorTextFieldFocusedBorderWidth),
                ),
            disabledBorder:
                widget.disabledBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(designSystem.dorTextFieldBorderRadius),
                  borderSide: BorderSide(
                    color: colors.neutral.shade0.withValues(alpha: 0.12),
                    width: designSystem.dorTextFieldUnfocusedBorderWidth,
                  ),
                ),
            errorBorder:
                widget.errorBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(designSystem.dorTextFieldBorderRadius),
                  borderSide: BorderSide(color: colors.error, width: designSystem.dorTextFieldUnfocusedBorderWidth),
                ),
            focusedErrorBorder:
                widget.focusedErrorBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(designSystem.dorTextFieldBorderRadius),
                  borderSide: BorderSide(color: colors.error, width: designSystem.dorTextFieldFocusedBorderWidth),
                ),
            suffixIcon: _showSuffixIcon(showError)
                ? Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: spacing.xxs),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        if (widget.suffixIcon != null)
                          Padding(
                            padding: EdgeInsetsDirectional.all(spacing.s),
                            child: SvgPicture.asset(
                              widget.suffixIcon!,
                              colorFilter: ColorFilter.mode(
                                widget.enabled
                                    ? widget.suffixIconColor != null
                                          ? widget.suffixIconColor!
                                          : context.colors.primary.shade20
                                    : context.colors.neutral.shade0.withValues(alpha: 0.32),
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        if (widget.isPassword) _buildShowPasswordIcon(),
                      ],
                    ),
                  )
                : null,
            prefixIcon: widget.prefixIcon != null
                ? Padding(
                    padding: EdgeInsetsDirectional.all(spacing.s),
                    child: SvgPicture.asset(
                      widget.prefixIcon!,
                      colorFilter: ColorFilter.mode(
                        widget.enabled
                            ? widget.prefixIconColor != null
                                  ? widget.prefixIconColor!
                                  : context.colors.neutral.shade30
                            : context.colors.neutral.shade0.withValues(alpha: 0.24),
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                : null,
          ),
          style:
              widget.style ??
              typography.bodyLarge.colored(switch ((
                widget.enabled,
                widget.error != null && showError,
                _focusNode.hasFocus,
              )) {
                (false, _, _) => colors.neutral.shade0.withValues(alpha: 0.32),
                (true, true, _) => colors.neutral.shade0,
                (true, false, _) => colors.neutral.shade0,
              }),
          onChanged: widget.onChanged,
          textCapitalization: widget.textCapitalization ?? TextCapitalization.none,
        ),
        ),
      ],
    );
  }

  bool _showSuffixIcon(bool showError) => widget.suffixIcon != null || widget.isPassword;

  Widget _buildShowPasswordIcon() => Actions(
    actions: const <Type, Action<Intent>>{},
    dispatcher: DisabledActionDispatcher(),
    child: FocusTraversalOrder(
      order: const NumericFocusOrder(double.infinity),
      child: IconButton(
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
        icon: SvgPicture.asset(
          _obscureText ? Assets.images.svg.icons.visibility : Assets.images.svg.icons.visibilityOff,
          colorFilter: ColorFilter.mode(context.colors.primary.shade20, BlendMode.srcIn),
        ),
      ),
    ),
  );
}

class DisabledActionDispatcher extends ActionDispatcher {
  @override
  Object invokeAction(Action<Intent> action, Intent intent, [BuildContext? context]) => Object();
}
