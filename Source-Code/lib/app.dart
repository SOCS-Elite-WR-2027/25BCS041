import 'package:material_ui/material_ui.dart';

import 'core/constants/app_strings.dart';
import 'core/constants/nav_items.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';
import 'widgets/empty_state_view.dart';

class CalmCampusApp extends StatefulWidget {
  const CalmCampusApp({super.key});

  @override
  State<CalmCampusApp> createState() => _CalmCampusAppState();
}

class _CalmCampusAppState extends State<CalmCampusApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _index = 0;

  void _setIndex(int value) => setState(() => _index = value);

  void _toggleTheme() {
    setState(() {
      _themeMode = switch (_themeMode) {
        ThemeMode.system => ThemeMode.light,
        ThemeMode.light => ThemeMode.dark,
        ThemeMode.dark => ThemeMode.system,
      };
    });
  }

  IconData get _themeIcon => switch (_themeMode) {
        ThemeMode.system => Icons.brightness_auto,
        ThemeMode.light => Icons.light_mode,
        ThemeMode.dark => Icons.dark_mode,
      };

  String get _themeLabel => switch (_themeMode) {
        ThemeMode.system => 'System theme',
        ThemeMode.light => 'Light theme',
        ThemeMode.dark => 'Dark theme',
      };

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        onBookTap: () => _setIndex(1),
        onCheckInTap: () => _setIndex(2),
        onLibraryTap: () => _setIndex(3),
      ),
      const PlaceholderTabScreen(
        title: 'Anonymous booking',
        message: 'Browse campus counsellors and tele-therapists, then place a discreet request using an alias.',
        icon: Icons.calendar_month_outlined,
      ),
      const PlaceholderTabScreen(
        title: 'Mood check-in',
        message: 'Log how you feel with a private daily check-in and see your recent mood trend.',
        icon: Icons.favorite_border,
      ),
      const PlaceholderTabScreen(
        title: 'Resource library',
        message: 'Find practical guides on stress, relationships, sleep, and self-care.',
        icon: Icons.menu_book_outlined,
      ),
      const PlaceholderTabScreen(
        title: 'Privacy & settings',
        message: 'Manage your alias, Discreet Mode, theme, and local data controls.',
        icon: Icons.shield_outlined,
      ),
    ];

    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(AppStrings.appName),
              Text(
                AppStrings.tagline,
                style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: _themeLabel,
              onPressed: _toggleTheme,
              icon: Icon(_themeIcon),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: KeyedSubtree(key: ValueKey(_index), child: screens[_index]),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _setIndex,
          destinations: [
            for (final item in appNavItems)
              NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: item.label,
              ),
          ],
        ),
      ),
    );
  }
}
