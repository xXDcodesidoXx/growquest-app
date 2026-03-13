import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/local/app_database.dart';
import '../../domain/providers/auth_provider.dart';
import '../../domain/providers/profile_provider.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/activities/activities_screen.dart';
import '../../presentation/screens/stats/stats_screen.dart';
import '../../presentation/screens/social/social_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/setup_profile_screen.dart';
import '../../presentation/screens/settings/settings_screen.dart';
import '../../presentation/screens/shell/main_shell.dart';

class AppRoutes {
  static const String login = '/login';
  static const String setupProfile = '/setup-profile';
  static const String settings = '/settings';
  static const String home = '/home';
  static const String activities = '/activities';
  static const String stats = '/stats';
  static const String social = '/social';
}

// ChangeNotifier that triggers router refresh on auth/profile changes
class _RouterNotifier extends ChangeNotifier {
  User? _user;
  ProfileData? _profile;
  bool _profileLoaded = false;

  void updateAuth(User? user) {
    if (_user?.uid != user?.uid) {
      _user = user;
      notifyListeners();
    }
  }

  void updateProfile(ProfileData? profile, bool loaded) {
    if (_profile?.id != profile?.id || _profileLoaded != loaded) {
      _profile = profile;
      _profileLoaded = loaded;
      notifyListeners();
    }
  }

  bool get isLoggedIn => _user != null;
  bool get hasProfile => _profile != null;
  bool get profileLoaded => _profileLoaded;
}

final _routerNotifierProvider =
    ChangeNotifierProvider<_RouterNotifier>((ref) {
  final notifier = _RouterNotifier();

  ref.listen(authStateProvider, (_, next) {
    notifier.updateAuth(next.valueOrNull);
  });

  ref.listen(profileProvider, (_, next) {
    notifier.updateProfile(next.valueOrNull, next.hasValue);
  });

  return notifier;
});

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = ref.watch(_routerNotifierProvider);

  return GoRouter(
    initialLocation: AppRoutes.login,
    refreshListenable: notifier,
    redirect: (context, state) {
      final isLoggedIn = notifier.isLoggedIn;
      final hasProfile = notifier.hasProfile;
      final profileLoaded = notifier.profileLoaded;

      final loc = state.matchedLocation;
      final isLoggingIn = loc == AppRoutes.login;
      final isSettingUp = loc == AppRoutes.setupProfile;

      // Not logged in → login
      if (!isLoggedIn && !isLoggingIn) return AppRoutes.login;

      // Logged in, at login → go to profile setup or home
      if (isLoggedIn && isLoggingIn) {
        if (profileLoaded && !hasProfile) return AppRoutes.setupProfile;
        return AppRoutes.home;
      }

      // Logged in, profile loaded, no profile → setup
      if (isLoggedIn && profileLoaded && !hasProfile && !isSettingUp) {
        return AppRoutes.setupProfile;
      }

      // Has profile but trying to go to setup → home
      if (isLoggedIn && hasProfile && isSettingUp) {
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.setupProfile,
        builder: (context, state) => const SetupProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.activities,
                builder: (context, state) => const ActivitiesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.stats,
                builder: (context, state) => const StatsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.social,
                builder: (context, state) => const SocialScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
