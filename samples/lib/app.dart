import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/add_trip/add_trip_page.dart';
import 'features/add_trail/add_trail_page.dart';

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const AddTripPage(),
      routes: [
        GoRoute(
          path: 'add-trail',
          builder: (context, state) => const AddTrailPage(),
        ),
      ],
    ),
  ],
);

class SkyLensApp extends ConsumerWidget {
  const SkyLensApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seed = const Color(0xFF4F46E5); // Indigo-like seed
    final theme = ThemeData(
      colorSchemeSeed: seed,
      useMaterial3: true,
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'SkyLens',
      theme: theme,
      routerConfig: _router,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
    );
  }
}
