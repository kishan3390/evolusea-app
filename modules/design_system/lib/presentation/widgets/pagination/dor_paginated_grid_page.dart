import 'dart:async';

import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_state.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const double _loadNextPageBoundaryOffset = 100;

/// A generic widget that displays a grid-like list with built-in pagination.
///
/// In order to use it you'll need to create two things first:
/// 1. A bloc that extends [DorPaginatedPageBloc].
/// 2. A service for loading list pages, that implements [DorPaginatedListLoader].
class DorPaginatedGridPage<B extends DorPaginatedPageBloc<ListItem>, ListItem> extends StatefulWidget {
  /// A factory function that creates a new instance of the bloc.
  ///
  /// The instance is automatically disposed at the end of this widget's life.
  final ValueGetter<B> blocFactory;

  /// A function that builds a widget for a single list item. You don't need to provide keys to your items - they're automatically populated with `ValueKey<ListItem>(items[index])`.
  final ListItemBuilder<ListItem> itemBuilder;

  /// A function that builds a widget that is displayed when the list is empty.
  ///
  /// It's automatically centered and wrapped in a [RefreshIndicator].
  final WidgetBuilder emptyBuilder;

  /// A function that builds a widget that is displayed when the list is loading the first page.
  ///
  /// It's automatically centered.
  final WidgetBuilder fullPageLoadingBuilder;

  /// A function that builds a widget that is displayed when the list is loading a new page but there already are some items loaded.
  ///
  /// It's displayed at the bottom of the list.
  final WidgetBuilder listItemLoadingBuilder;

  /// Padding that wraps the [ListView].
  final EdgeInsetsDirectional listPadding;

  /// The main axis spacing between items.
  final double mainAxisSpacing;

  /// The cross axis spacing between items.
  final double crossAxisSpacing;

  final String? title;

  final EdgeInsetsDirectional? titlePadding;

  final bool displayItemsCounter;

  const DorPaginatedGridPage({
    required this.blocFactory,
    required this.itemBuilder,
    required this.emptyBuilder,
    required this.fullPageLoadingBuilder,
    required this.listItemLoadingBuilder,
    this.title,
    this.titlePadding,
    this.displayItemsCounter = false,
    this.listPadding = EdgeInsetsDirectional.zero,
    this.mainAxisSpacing = 0,
    this.crossAxisSpacing = 0,
    super.key,
  });

  @override
  State<DorPaginatedGridPage<B, ListItem>> createState() => _DorPaginatedGridPageState<B, ListItem>();
}

class _DorPaginatedGridPageState<B extends DorPaginatedPageBloc<ListItem>, ListItem>
    extends State<DorPaginatedGridPage<B, ListItem>> {
  late final ScrollController scrollController = ScrollController();
  late final B bloc;

  Completer<void>? refreshCompleter;

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    scrollController.dispose();
    if (refreshCompleter != null) {
      refreshCompleter!.complete();
      refreshCompleter = null;
    }
    super.dispose();
  }

  void _onScroll() {
    if (scrollController.position.pixels > scrollController.position.maxScrollExtent - _loadNextPageBoundaryOffset) {
      bloc.add(DorPaginatedPageLoadNextPageEvent());
    }
  }

  Future<void> _refresh() {
    if (refreshCompleter != null) {
      refreshCompleter!.complete();
    }
    refreshCompleter = Completer<void>();
    bloc.add(DorPaginatedPageRefreshEvent());
    return refreshCompleter!.future;
  }

  @override
  Widget build(BuildContext context) => BlocProvider<B>(
    create: (_) => bloc = widget.blocFactory()..add(DorPaginatedPageInitEvent()),
    child: BlocConsumer<B, DorPaginatedPageState<ListItem>>(
      listener: (BuildContext context, DorPaginatedPageState<ListItem> state) {
        if (!state.isLoading && refreshCompleter != null) {
          refreshCompleter!.complete();
          refreshCompleter = null;
        }
      },
      builder: (BuildContext context, DorPaginatedPageState<ListItem> state) {
        final List<ListItem> items = state.loadedPages
            .expand((DorPaginatedListPage<ListItem> page) => page.items)
            .toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if ((widget.title != null || widget.displayItemsCounter) && items.isNotEmpty)
              Padding(
                padding: widget.titlePadding ?? EdgeInsetsDirectional.symmetric(horizontal: context.spacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (widget.title != null)
                      Text(
                        widget.title!,
                        style: context.typography.titleLarge.colored(
                          context.colors.neutral.shade0,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    if (widget.title != null && widget.displayItemsCounter) SizedBox(height: context.spacing.xxs),
                    if (widget.displayItemsCounter)
                      Text(
                        DesignSystemStrings.of(context).dor_paginated_page_items_counter(items.length),
                        style: context.typography.bodySmall.colored(
                          context.colors.neutral.shade20,
                        ),
                        textAlign: TextAlign.start,
                      ),
                  ],
                ),
              ),

            Expanded(
              child: Builder(
                builder: (BuildContext context) {
                  if (items.isEmpty && state.isLoading) {
                    return Center(child: widget.fullPageLoadingBuilder(context));
                  } else if (items.isEmpty && !state.isLoading) {
                    return RefreshIndicator.adaptive(
                      onRefresh: _refresh,
                      child: CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: <Widget>[
                          SliverFillRemaining(
                            child: widget.emptyBuilder(context),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return RefreshIndicator.adaptive(
                      onRefresh: _refresh,
                      edgeOffset: -16,
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        separatorBuilder: (BuildContext context, int index) => SizedBox(height: widget.mainAxisSpacing),
                        controller: scrollController,
                        padding: widget.listPadding,
                        itemCount: (items.length / 2).ceil() + (state.isLoading ? 1 : 0),
                        itemBuilder: (BuildContext context, int index) {
                          final int firstIndex = index * 2;
                          final int secondIndex = firstIndex + 1;

                          if (state.isLoading && index == (items.length / 2).ceil() && items.length > 1) {
                            return Center(
                              child: widget.listItemLoadingBuilder(context),
                            );
                          }

                          return IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Expanded(
                                  child: KeyedSubtree(
                                    key: ValueKey<ListItem>(items[firstIndex]),
                                    child: widget.itemBuilder(context, items, firstIndex),
                                  ),
                                ),
                                SizedBox(width: widget.crossAxisSpacing),
                                secondIndex < items.length
                                    ? Expanded(
                                        child: KeyedSubtree(
                                          key: ValueKey<ListItem>(items[secondIndex]),
                                          child: widget.itemBuilder(context, items, secondIndex),
                                        ),
                                      )
                                    : const Spacer(),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        );
      },
    ),
  );
}
