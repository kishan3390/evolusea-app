import 'package:core/domain/enums/path_status.dart';
import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_chip.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_chip_outlined.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/path_status_extension.dart';
import 'package:f_paths/generated/l10n.dart';
import 'package:f_paths/presentation/pages/path_details_page/cubit/path_details_cubit.dart';
import 'package:f_paths/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';
import 'package:relative_time/relative_time.dart';
import 'package:go_router/go_router.dart';

class PathDetailsBody extends HookWidget {
  const PathDetailsBody({
    required this.path,
    required this.languageProvider,
    required this.pathDetailsCubit,
    required this.isLoading,
    required this.popToRouteNameAfterEdit,
  });

  final UserPath path;
  final LanguageProvider languageProvider;
  final PathDetailsCubit pathDetailsCubit;
  final bool isLoading;
  final String? popToRouteNameAfterEdit;
  @override
  Widget build(BuildContext context) => PositionedDirectional(
    top: MediaQuery.paddingOf(context).top,
    start: 0,
    end: 0,
    bottom: 0,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
      child: Column(
        children: <Widget>[
          SizedBox(height: context.spacing.s),
          Text(
            path.title,
            style: context.typography.titleLarge,
          ),
          SizedBox(height: context.spacing.s),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              DorIconChip(
                icon: path.status.chipIcon,
                title: path.status.chipTitle,
                backgroundColor: path.status.chipBackgroundColor(context),
                textColor: path.status.chipContentColor(context),
                iconColor: path.status.chipIconColor(context),
              ),
              SizedBox(width: context.spacing.xs),
              DorIconChipOutlined(
                icon: Assets.images.svg.icons.today,
                title: toBeginningOfSentenceCase(
                  path.date.endOfDay.relativeTimeLocale(
                    languageProvider.language,
                    timeUnits: <TimeUnit>[TimeUnit.day, TimeUnit.week, TimeUnit.month, TimeUnit.year],
                  ),
                ),
              ),
            ],
          ),
          if (path.description != null)
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: context.spacing.xxl),
                child: SingleChildScrollView(
                  child: Text(
                    path.description!,
                    style: context.typography.bodyLarge.colored(
                      context.colors.neutral.shade20,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
            )
          else
            const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
            width: double.infinity,
            child: path.status != PathStatus.completed
                ? Row(
                    children: <Widget>[
                      Expanded(
                        child: DorButton.outlined(
                          text: FPathsStrings.of(context).path_details_page_edit_path_button_label,
                          //Didn't use callback since it cannot be passed as path parameter, so push notification redirect will unable editing the note
                          onPressed: () => context.pushNamed(
                            FPathsRoutes.addNewPath.name,
                            extra: path,
                            queryParameters: <String, String?>{
                              'popToRouteName': popToRouteNameAfterEdit ?? null,
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: context.spacing.xs),
                      Expanded(
                        child: DorButton.filled(
                          isLoading: isLoading,
                          text: FPathsStrings.of(context).path_details_page_complete_path_button_label,
                          onPressed: pathDetailsCubit.completePath,
                        ),
                      ),
                    ],
                  )
                : DorButton.outlined(
                    isLoading: isLoading,
                    text: FPathsStrings.of(context).path_details_page_restore_path_button_label,
                    onPressed: pathDetailsCubit.restorePath,
                  ),
          ),
        ],
      ),
    ),
  );
}
