import 'package:core/routing/utils/route_definition.dart';
import 'package:f_quotes/presentation/pages/quotes_list/quotes_list_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FQuotesRoutes {
  static const RouteDefinition quotesList = RouteDefinition(
    path: '/quotes',
    name: 'f_quotes_list',
  );

  static List<GoRoute> getSubtree() => <GoRoute>[
    GoRoute(
      path: quotesList.path,
      name: quotesList.name,
      builder: (BuildContext context, GoRouterState state) => const QuotesListPage(),
    ),
  ];
}
