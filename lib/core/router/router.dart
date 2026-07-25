import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/users/presentation/screens/user_list_screen.dart';
import '../../features/users/presentation/screens/user_details_screen.dart';
import 'error_screen.dart';

part 'router.g.dart';

enum AppRoute {
  users('/'),
  userDetails('/user/:userId');

  final String path;
  const AppRoute(this.path);
}

@riverpod
GoRouter goRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoute.users.path,
    debugLogDiagnostics: true,
    errorBuilder: (context, state) => ErrorScreen(error: state.error),
    routes: [
      GoRoute(
        path: AppRoute.users.path,
        name: AppRoute.users.name,
        builder: (context, state) => const UserListScreen(),
        routes: [
          GoRoute(
            path: 'user/:userId',
            name: AppRoute.userDetails.name,
            builder: (context, state) {
              final userId = int.parse(state.pathParameters['userId']!);
              return UserDetailsScreen(userId: userId);
            },
          ),
        ],
      ),
    ],
  );
}
