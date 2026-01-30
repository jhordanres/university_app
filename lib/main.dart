import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:university_app/core/theme/app_theme.dart';
import 'package:university_app/core/router/app_router.dart';

void main() {
  runApp(
    const ProviderScope(
      child: UniversityApp(),
    ),
  );
}

class UniversityApp extends StatelessWidget {
  const UniversityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'University App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: appRouterProvider,
    );
  }
}
