import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';
import '../../features/projects/projects_screen.dart';
import '../../features/templates/templates_screen.dart';
import '../../features/typography/font_studio_screen.dart';
import '../../features/settings/settings_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => _Shell(shell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/projects', builder: (_, __) => const ProjectsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
              path: '/templates', builder: (_, __) => const TemplatesScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/fonts', builder: (_, __) => const FontStudioScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
        ]),
      ],
    ),
  ],
);

class _Shell extends StatelessWidget {
  const _Shell({required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) =>
            shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'خانه'),
          NavigationDestination(
              icon: Icon(Icons.folder_open), label: 'پروژه‌ها'),
          NavigationDestination(
              icon: Icon(Icons.dashboard_customize_outlined), label: 'قالب‌ها'),
          NavigationDestination(
              icon: Icon(Icons.text_fields), label: 'فونت'),
          NavigationDestination(
              icon: Icon(Icons.settings_outlined), label: 'تنظیمات'),
        ],
      ),
    );
  }
}
