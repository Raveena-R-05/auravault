import 'package:go_router/go_router.dart';
import 'screens/story_screen.dart';
import 'screens/home_shell.dart';
import 'screens/settings_screen.dart';
import 'state/app_state.dart';

GoRouter createRouter(AppState appState) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'story',
        builder: (context, state) => const StoryScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeShell(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
    refreshListenable: appState,
  );
}


