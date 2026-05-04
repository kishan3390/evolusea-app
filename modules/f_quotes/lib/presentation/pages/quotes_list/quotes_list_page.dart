import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_empty_list_placeholder.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_quotes/generated/l10n.dart';
import 'package:f_quotes/presentation/pages/quotes_list/cubit/quotes_list_cubit.dart';
import 'package:f_quotes/presentation/pages/quotes_list/widgets/quote_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class QuotesListPage extends HookWidget {
  const QuotesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final QuotesListCubit cubit = useBloc<QuotesListCubit>();
    final FQuotesStrings strings = FQuotesStrings.of(context);

    return Scaffold(
      backgroundColor: context.colors.primary.shade50,
      appBar: DorTopAppBar(
        hasBackArrow: true,
        onBackArrowPressed: Navigator.of(context).pop,
        title: strings.quotes_list_page_title,
        isDark: true,
      ),
      body: DorRoundedContainer(
        padding: EdgeInsets.zero,
        child: DorPaginatedPage<QuotesListCubit, DailyQuote>(
          title: strings.quotes_list_page_list_title,
          titlePadding: EdgeInsetsDirectional.only(
            start: context.spacing.sm,
            end: context.spacing.sm,
            top: context.spacing.m,
            bottom: context.spacing.xs,
          ),
          displayItemsCounter: false,
          separatorHeight: context.spacing.s,
          listPadding: EdgeInsetsDirectional.only(
            top: context.spacing.sm,
            start: context.spacing.sm,
            end: context.spacing.sm,
            bottom: context.spacing.sm,
          ),
          blocFactory: () => cubit,
          itemBuilder:
              (
                BuildContext context,
                List<DailyQuote> quotes,
                int index,
              ) => QuoteCard(quote: quotes[index]),
          emptyBuilder: (BuildContext context) => EmptyListPlaceholder(
            title: strings.quotes_list_page_empty_list_title,
            description: strings.quotes_list_page_empty_list_description,
            icon: Assets.images.svg.icons.noteEmpty,
            bottomOffset: context.spacing.xxl,
          ),
          fullPageLoadingBuilder: (BuildContext context) => const DorLoader(),
          listItemLoadingBuilder: (BuildContext context) => const DorLoader(),
        ),
      ),
    );
  }
}
