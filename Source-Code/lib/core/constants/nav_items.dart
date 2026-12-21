import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';

class AppNavItem {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  const AppNavItem({required this.label, required this.icon, required this.selectedIcon});
}

const appNavItems = <AppNavItem>[
  AppNavItem(label: AppStrings.home, icon: Icons.home_outlined, selectedIcon: Icons.home),
  AppNavItem(label: AppStrings.book, icon: Icons.calendar_month_outlined, selectedIcon: Icons.calendar_month),
  AppNavItem(label: AppStrings.checkIn, icon: Icons.favorite_border, selectedIcon: Icons.favorite),
  AppNavItem(label: AppStrings.library, icon: Icons.menu_book_outlined, selectedIcon: Icons.menu_book),
  AppNavItem(label: AppStrings.privacy, icon: Icons.shield_outlined, selectedIcon: Icons.shield),
];
