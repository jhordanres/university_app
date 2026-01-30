import 'package:go_router/go_router.dart';

import 'package:university_app/features/universities/domain/entities/university.dart';
import 'package:university_app/features/universities/presentation/screens/universities_screen.dart';
import 'package:university_app/features/universities/presentation/screens/university_detail_screen.dart';

final appRouterProvider = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const UniversitiesScreen(),
      routes: [
        GoRoute(
          path: 'detail',
          builder: (context, state) {
            final university = state.extra as University;
            return UniversityDetailScreen(university: university);
          },
        ),
      ],
    ),
  ],
);
