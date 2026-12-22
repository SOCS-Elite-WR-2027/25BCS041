import 'package:material_ui/material_ui.dart';

import 'core/constants/app_strings.dart';
import 'core/constants/nav_items.dart';
import 'core/theme/app_theme.dart';
import 'data/storage/local_store.dart';
import 'data/storage/shared_prefs_store.dart';
import 'features/booking/booking_hub_screen.dart';
import 'features/checkin/checkin_screen.dart';
import 'features/home/home_screen.dart';
import 'features/library/library_screen.dart';
import 'features/privacy/app_lock_screen.dart';
import 'features/privacy/privacy_screen.dart';
import 'state/app_state.dart';

class CalmCampusApp extends StatefulWidget {
  final LocalStore? store;

  const CalmCampusApp({super.key, this.store});

  @override
  State<CalmCampusApp> createState() => _CalmCampusAppState();
}

class _CalmCampusAppState extends State<CalmCampusApp> {
  late final AppState _state;
  int _index = 0;
  String? _libraryResourceId;
  bool _unlocked = false;

  @override
  void initState() {
    super.initState();
    _state = AppState(widget.store ?? SharedPrefsStore());
    _state.init();
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  void _setIndex(int value) {
    setState(() {
      _index = value;
      if (value != 3) _libraryResourceId = null;
    });
  }

  void _openResource(String resourceId) {
    setState(() {
      _index = 3;
      _libraryResourceId = resourceId;
    });
  }

  Future<void> _cycleTheme() async {
    final current = _state.settings.themeMode;
    final next = switch (current) {
      'system' => 'light',
      'light' => 'dark',
      _ => 'system',
    };
    await _state.setThemeMode(next);
  }

  IconData get _themeIcon => switch (_state.settings.themeMode) {
        'system' => Icons.brightness_auto,
        'light' => Icons.light_mode,
        _ => Icons.dark_mode,
      };

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _state,
      builder: (context, _) {
        final locked = _state.initialized && _state.settings.appLockEnabled && !_unlocked;
        final screens = <Widget>[
          HomeScreen(
            state: _state,
            onBookTap: () => _setIndex(1),
            onCheckInTap: () => _setIndex(2),
            onLibraryTap: () => _setIndex(3),
            onResourceTap: () => _openResource('r1'),
          ),
          BookingHubScreen(state: _state),
          CheckInScreen(state: _state),
          LibraryScreen(state: _state, initialResourceId: _libraryResourceId),
          PrivacyScreen(state: _state),
        ];

        return MaterialApp(
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _state.themeMode,
          home: Scaffold(
            appBar: locked
                ? null
                : AppBar(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(AppStrings.appName),
                        Text(
                          AppStrings.tagline,
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    actions: [
                      IconButton(
                        tooltip: 'Change theme',
                        onPressed: _cycleTheme,
                        icon: Icon(_themeIcon),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
            body: !_state.initialized
                ? const Center(child: CircularProgressIndicator())
                : locked
                    ? AppLockScreen(
                        aliasCode: _state.settings.aliasCode,
                        onUnlock: () => setState(() => _unlocked = true),
                      )
                    : AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: KeyedSubtree(key: ValueKey(_index), child: screens[_index]),
                      ),
            bottomNavigationBar: locked
                ? null
                : NavigationBar(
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
      },
    );
  }
}
