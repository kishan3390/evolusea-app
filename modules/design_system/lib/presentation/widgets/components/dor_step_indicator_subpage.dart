import 'dart:async';
import 'dart:io';

import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/style/number_formats.dart';
import 'package:design_system/style/spacing.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

const Duration _nextPageAnimationDuration = Duration(milliseconds: 300);

typedef StepValidator = bool Function(int stepIndex);

typedef OnFinished = Future<void> Function();

typedef OnPageChanged = void Function(int currentStepIndex);

/// Subpage widget that displays a list of steps with a progress indicator
/// and a button to navigate between steps.
///
/// The user can navigate between steps by clicking the "Next" button.
/// The user can finish the steps by clicking the "Finish" button.
///
/// The user can navigate back to the previous step by clicking the "Back" button.
class DorStepIndicatorSubpage extends HookWidget {
  DorStepIndicatorSubpage({
    required this.steps,
    required this.onFinished,
    required this.stepValidator,
    required this.isLoading,
    required this.isIndicatorVisible,
    required this.onPageChanged,
    super.key,
  }) : assert(steps.isNotEmpty, 'Provide at least one step');

  /// List of steps to be displayed in the subpage
  final List<Widget> steps;

  /// Callback to be called when the user finishes all steps
  final OnFinished onFinished;

  /// Validator for each step to check if the step can be completed
  final StepValidator stepValidator;

  /// Indicates if the next/finish button should show a loading indicator
  final bool isLoading;

  /// Indicates if the indicator should be visible
  final bool isIndicatorVisible;

  final OnPageChanged onPageChanged;

  @override
  Widget build(BuildContext context) {
    final PageController pageController = usePageController();
    final ValueNotifier<double> progress = useState(1 / steps.length);
    final ValueNotifier<int> currentPage = useState(0);

    final DesignSystemStrings strings = DesignSystemStrings.of(context);
    final Spacing spacing = context.spacing;

    return Scaffold(
      backgroundColor: context.colors.neutral,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (isIndicatorVisible) ...<Widget>[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.xs),
              child: LinearProgressIndicator(value: progress.value),
            ),
            SizedBox(height: spacing.m),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.m),
              child: Text(
                strings.dor_step_indicator_subpage_step_count(
                  DorNumberFormats.decimal.format(currentPage.value + 1),
                  DorNumberFormats.decimal.format(steps.length),
                ),
                style: context.typography.bodyLarge.colored(context.colors.neutral.shade0),
              ),
            ),
          ],
          Flexible(
            child: PageView.builder(
              physics: const NeverScrollableScrollPhysics(),
              controller: pageController,
              onPageChanged: (int value) {
                progress.value = (value + 1) / (steps.length);
                currentPage.value = value;
                onPageChanged(currentPage.value);
              },
              itemCount: steps.length,
              itemBuilder: (BuildContext context, int index) => Padding(
                padding: EdgeInsetsDirectional.only(start: spacing.sm, end: spacing.m, top: spacing.s),
                child: steps[index],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.m).copyWith(top: spacing.s),
              child: SizedBox(
                width: double.infinity,
                child: AnimatedCrossFade(
                  sizeCurve: Curves.easeInOut,
                  crossFadeState: currentPage.value > 0 ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                  duration: _nextPageAnimationDuration,
                  firstChild: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        child: DorButton.outlined(
                          text: strings.dor_step_indicator_subpage_back,
                          onPressed: () => pageController.previousPage(
                            duration: _nextPageAnimationDuration,
                            curve: Curves.easeInOut,
                          ),
                        ),
                      ),
                      SizedBox(width: spacing.xs),
                      Expanded(
                        child: DorButton.filled(
                          text: currentPage.value == steps.length - 1
                              ? strings.dor_step_indicator_subpage_complete
                              : strings.dor_step_indicator_subpage_continue,
                          isLoading: isLoading,
                          onPressed: () async {
                            FocusScope.of(context).unfocus();
                            if (currentPage.value == steps.length - 1) {
                              await onFinished();
                            } else {
                              if (stepValidator(currentPage.value)) {
                                unawaited(
                                  pageController.nextPage(
                                    duration: _nextPageAnimationDuration,
                                    curve: Curves.easeInOut,
                                  ),
                                );
                              }
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  secondChild: SizedBox(
                    width: double.infinity,
                    child: DorButton.filled(
                      text: strings.dor_step_indicator_subpage_continue,
                      isLoading: isLoading,
                      onPressed: () async {
                        FocusScope.of(context).unfocus();
                        if (currentPage.value == steps.length - 1) {
                          await onFinished();
                        } else {
                          if (stepValidator(currentPage.value)) {
                            unawaited(
                              pageController.nextPage(duration: _nextPageAnimationDuration, curve: Curves.easeInOut),
                            );
                          }
                        }
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (Platform.isAndroid) SizedBox(height: context.spacing.sm),
        ],
      ),
    );
  }
}
