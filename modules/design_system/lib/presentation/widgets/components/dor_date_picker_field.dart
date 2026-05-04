import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:design_system/presentation/widgets/components/dor_text_field.dart';
import 'package:design_system/style/app_colors.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

/// A custom date picker field widget that allows users to select a date.
///
/// This widget integrates with both Material and Cupertino date pickers
/// depending on the platform. It displays the selected date in a text field
/// and provides an error message if needed.
class DorDatePickerField extends StatefulWidget {
  /// The label text to display above the date picker field.
  final String label;

  /// The currently selected date.
  final DateTime? value;

  /// Called when the user selects a date.
  final ValueChanged<DateTime> onChanged;

  /// The initial date to display when the date picker is first shown.
  final DateTime? initialDate;

  /// The earliest date the user can select.
  final DateTime firstDate;

  /// The latest date the user can select.
  final DateTime lastDate;

  /// The error message to display below the date picker field.
  final String? error;

  /// Whether to hide the error message.
  final bool hideErrorMessage;

  /// Whether the date picker field is enabled.
  final bool enabled;

  /// Optional hint text to display in the date picker field.
  final String? hintText;

  const DorDatePickerField({
    required this.value,
    required this.onChanged,
    required this.label,
    required this.firstDate,
    required this.lastDate,
    this.error,
    this.hideErrorMessage = false,
    this.initialDate,
    this.enabled = true,
    this.hintText,
    super.key,
  });

  @override
  State<DorDatePickerField> createState() => _DorDatePickerFieldState();
}

class _DorDatePickerFieldState extends State<DorDatePickerField> {
  late FocusNode _focusNode;
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
    _controller = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.text = _getDateLabel(context, widget.value);
    });
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChange)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(DorDatePickerField oldWidget) {
    if (oldWidget.value != widget.value) {
      setState(() {
        _controller.text = _getDateLabel(context, widget.value);
      });
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) => DorTextField(
    focusNode: _focusNode,
    label: widget.label,
    enabled: widget.enabled,
    suffixIcon: Assets.images.svg.icons.navigateNext,
    controller: _controller,
    error: widget.error,
    hideErrorMessage: widget.hideErrorMessage,
    hint: widget.hintText,
  );

  void _onFocusChange() {
    if (_focusNode.hasFocus && widget.enabled) {
      _onFocus();
    }
    setState(doNothing);
  }

  void _onFocus() {
    context.hideKeyboard();
    _showDatePicker();
  }

  Future<void> _showDatePicker() async {
    DateTime? selectedDate;
    await context.showBottomSheet<DateTime>(
      isScrollControlled: false,
      useRootNavigator: true,
      body: DorBottomSheet(
        title: DesignSystemStrings.of(context).date_picker_title,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(
              height: MediaQuery.of(context).size.height / 4,
              child: CupertinoTheme(
                data: CupertinoThemeData(
                  textTheme: CupertinoTextThemeData(
                    dateTimePickerTextStyle: context.typography.titleLarge,
                  ),
                ),
                child: CupertinoDatePicker(
                  maximumYear: widget.lastDate.year,
                  minimumYear: widget.firstDate.year,
                  initialDateTime: widget.initialDate,
                  mode: CupertinoDatePickerMode.date,
                  onDateTimeChanged: (DateTime value) => selectedDate = value,
                  minimumDate: widget.firstDate,
                  maximumDate: widget.lastDate,
                  backgroundColor: context.colors.neutral.shade90,
                  selectionOverlayBuilder:
                      (BuildContext overlayContext, {required int columnCount, required int selectedIndex}) {
                        final AppColors overlayColors = overlayContext.colors;
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: selectedIndex == 0
                                ? BorderRadius.only(
                                    topLeft: Radius.circular(context.designSystem.radiusS),
                                    bottomLeft: Radius.circular(context.designSystem.radiusS),
                                  )
                                : selectedIndex == columnCount - 1
                                ? BorderRadius.only(
                                    topRight: Radius.circular(context.designSystem.radiusS),
                                    bottomRight: Radius.circular(context.designSystem.radiusS),
                                  )
                                : BorderRadius.zero,
                            color: overlayColors.tertiary.withValues(
                              alpha: 0.12,
                            ),
                          ),
                        );
                      },
                ),
              ),
            ),
            SizedBox(
              height: context.spacing.sm,
            ),
            const DorDivider(),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.spacing.sm,
                vertical: context.spacing.s,
              ),
              child: DorButton.filled(
                text: DesignSystemStrings.of(context).date_picker_button_label,
                onPressed: () {
                  widget.onChanged(selectedDate ?? DateTime.now());
                  context.pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDateLabel(BuildContext context, DateTime? date) => date != null ? date.toFormattedString(context) : '';
}
