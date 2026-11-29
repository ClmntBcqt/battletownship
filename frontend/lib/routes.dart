import 'package:battlemap/pages/changelog_page.dart';
import 'package:battlemap/pages/settings_page.dart';
import 'package:battlemap/pages/settings_user_page.dart';
import 'package:battlemap/services/auth_service.dart';
import 'package:battlemap/pages/auth_page.dart';
import 'package:battlemap/pages/map_page.dart';
import 'package:battlemap/pages/scan_page.dart';
import 'package:battlemap/widgets/shared/main_layout.dart';
import 'package:go_router/go_router.dart';

GoRouter getGoRouter(AuthService authService) => GoRouter(
  initialLocation: "/auth",

  refreshListenable: authService,

  redirect: (context, state) async {
    final isAuthenticated = await authService.isAuthenticated;

    if (!isAuthenticated) {
      return "/auth";
    }

    return null;
  },

  routes: [
    ShellRoute(
      builder: (_, _, child) => AppLayout(child: child),
      routes: [
        GoRoute(path: "/app/map", builder: (_, _) => MapPage()),
        GoRoute(path: "/app/scans", builder: (_, _) => ScanPage()),
        GoRoute(path: "/app/settings", builder: (_, _) => SettingsPage()),
      ],
    ),

    GoRoute(path: "/settings/user", builder: (_, _) => SettingsUserPage()),

    GoRoute(path: "/auth", builder: (_, _) => AuthPage()),

    GoRoute(path: "/changelog", builder: (_, _) => ChangelogPage()),
  ],
);
