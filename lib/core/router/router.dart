import 'package:go_router/go_router.dart';
import 'package:mira/core/router/router_refresh_notifier.dart';
import 'package:mira/core/router/scaffold_with_bottom_nav_bar.dart';
import 'package:mira/features/auth/presentation/auth_notifier.dart';
import 'package:mira/features/auth/presentation/login_screen.dart';
import 'package:mira/features/auth/presentation/signup_screen.dart';
import 'package:mira/features/auth/presentation/splash_screen.dart';
import 'package:mira/features/auth/presentation/profile_screen.dart';
import 'package:mira/features/diary/presentation/chat_screen.dart';
import 'package:mira/features/diary/presentation/diary_detail_screen.dart';
import 'package:mira/features/diary/presentation/home_screen.dart';
import 'package:mira/features/diary/presentation/manual_diary_write_screen.dart';
import 'package:mira/features/translate/presentation/translate_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final authState = ref.watch(authProvider);
  final refreshNotifier = ref.watch(routerRefreshProvider.notifier);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      if (authState.isLoading) return null;

      final bool loggedIn = authState.value != null;
      final bool loggingIn =
          state.matchedLocation == '/login' ||
          state.matchedLocation == '/signup';

      if (!loggedIn) {
        return loggingIn ? null : '/login';
      }

      if (loggingIn) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithBottomNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/translate',
                builder: (context, state) => const TranslateScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(path: '/chat', builder: (context, state) => const ChatScreen()),
      GoRoute(
        path: '/diary/write',
        builder: (context, state) => const ManualDiaryWriteScreen(),
      ),
      GoRoute(
        path: '/diary/detail/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return DiaryDetailScreen(diaryId: id);
        },
      ),
    ],
  );
}
