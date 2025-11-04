import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/quotes/pages/list_quote_page.dart';
import '../../features/quotes/pages/edit_quote_page.dart';

final appRouter = GoRouter(
  initialLocation: '/quote',
  routes: [
    GoRoute(
      path: '/quote',
      builder: (context, state) => const ListQuotePage(),
    ),
    GoRoute(
      path: '/quote/new',
      builder: (context, state) => const EditQuotePage(),
    ),
    GoRoute(
      path: '/quote/:id',
      builder: (context, state) {
        final idParam = state.pathParameters['id'];
        final id = idParam != null ? int.tryParse(idParam) : null;
        return EditQuotePage(quoteId: id);
      },
    ),
  ],
);

