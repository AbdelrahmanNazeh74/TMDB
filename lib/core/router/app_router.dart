import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/movies/presentation/pages/movies_list_screen.dart';
import '../../features/movies/presentation/pages/movie_details_screen.dart';
import '../../features/movies/presentation/pages/favorites_screen.dart';
import '../../features/movies/presentation/pages/main_nav_screen.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    initialLocation: '/',
    navigatorKey: _rootNavigatorKey,
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainNavScreen(child: child),
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const MoviesListScreen(),
          ),
          GoRoute(
            path: '/favorites',
            builder: (context, state) => const FavoritesScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/movie-details/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final movieId = int.parse(state.pathParameters['id']!);
          return MovieDetailsScreen(movieId: movieId);
        },
      ),
    ],
  );
}
