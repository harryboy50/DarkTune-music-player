import 'package:go_router/go_router.dart';
import 'main_shell.dart';
import 'page_route_transitions.dart';
import '../../features/authentication/presentation/pages/splash_screen.dart';
import '../../features/authentication/presentation/pages/onboarding_screen.dart';
import '../../features/authentication/presentation/pages/welcome_screen.dart';
import '../../features/authentication/presentation/pages/login_screen.dart';
import '../../features/authentication/presentation/pages/signup_screen.dart';
import '../../features/authentication/presentation/pages/forgot_password_screen.dart';
import '../../features/home/presentation/pages/home_screen.dart';
import '../../features/search/presentation/pages/search_screen.dart';
import '../../features/library/presentation/pages/library_screen.dart';
import '../../features/downloads/presentation/pages/downloads_screen.dart';
import '../../features/profile/presentation/pages/profile_screen.dart';
import '../../features/player/presentation/pages/player_screen.dart';
import '../../features/lyrics/presentation/pages/lyrics_screen.dart';
import '../../features/settings/presentation/pages/settings_screen.dart';
import '../../features/playlist/presentation/pages/playlist_detail_screen.dart';

abstract class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        pageBuilder: (context, state) => PageRouteTransitions.fadeIn(
          context: context,
          state: state,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: '/onboarding',
        pageBuilder: (context, state) => PageRouteTransitions.fadeIn(
          context: context,
          state: state,
          child: const OnboardingScreen(),
        ),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/player',
        pageBuilder: (context, state) => PageRouteTransitions.slideUp(
          context: context,
          state: state,
          child: const PlayerScreen(),
        ),
      ),
      GoRoute(
        path: '/lyrics',
        pageBuilder: (context, state) => PageRouteTransitions.slideUp(
          context: context,
          state: state,
          child: const LyricsScreen(),
        ),
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) => PageRouteTransitions.slideRight(
          context: context,
          state: state,
          child: const SettingsScreen(),
        ),
      ),
      GoRoute(
        path: '/playlist-detail',
        pageBuilder: (context, state) => PageRouteTransitions.slideRight(
          context: context,
          state: state,
          child: const PlaylistDetailScreen(),
        ),
      ),

      // Stateful Shell Route for persistent Mini Player & Bottom Navigation
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/library',
                builder: (context, state) => const LibraryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/downloads',
                builder: (context, state) => const DownloadsScreen(),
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
    ],
  );
}
