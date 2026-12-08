import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';

class ShellDestination {
  final String Function(AppLocalizations l10n) label;
  final IconData icon;
  final IconData selectedIcon;

  const ShellDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  static final List<ShellDestination> leader = [
    ShellDestination(
      label: (l10n) => l10n.map,
      icon: Icons.map_outlined,
      selectedIcon: Icons.map_rounded,
    ),
    ShellDestination(
      label: (l10n) => l10n.zones,
      icon: Icons.pin_drop_outlined,
      selectedIcon: Icons.pin_drop_rounded,
    ),
    ShellDestination(
      label: (l10n) => l10n.alerts,
      icon: Icons.notifications_outlined,
      selectedIcon: Icons.notifications_rounded,
    ),
    ShellDestination(
      label: (l10n) => l10n.more,
      icon: Icons.menu_rounded,
      selectedIcon: Icons.menu_rounded,
    ),
  ];

  static final List<ShellDestination> hajji = [
    ShellDestination(
      label: (l10n) => l10n.home,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    ShellDestination(
      label: (l10n) => l10n.map,
      icon: Icons.map_outlined,
      selectedIcon: Icons.map_rounded,
    ),
    ShellDestination(
      label: (l10n) => l10n.tasks,
      icon: Icons.checklist_outlined,
      selectedIcon: Icons.checklist_rounded,
    ),
    ShellDestination(
      label: (l10n) => l10n.profile,
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
    ),
  ];
}
