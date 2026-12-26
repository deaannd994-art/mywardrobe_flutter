import 'package:flutter/material.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';
import 'outfit_planner_screen.dart';
import 'profile_screen.dart';
import 'wardrobe_screen.dart';

class MainShell extends StatefulWidget {
  final WardrobeState state;
  final int initialIndex;

  const MainShell({
    super.key,
    required this.state,
    this.initialIndex = 0,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  void _switchTab(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);

    final screens = [
      DashboardScreen(
        state: widget.state,
        onNavigateTab: _switchTab,
      ),
      WardrobeScreen(state: widget.state),
      OutfitPlannerScreen(state: widget.state),
      ProfileScreen(state: widget.state),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: Container(
        height: 72 + MediaQuery.of(context).padding.bottom,
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          border: Border(top: BorderSide(color: ext.border, width: 1)),
          boxShadow: ext.isDark
              ? const []
              : const [
                  BoxShadow(
                    color: Color(0x0D49382F),
                    blurRadius: 16,
                    offset: Offset(0, -4),
                  ),
                ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              label: 'Home',
              icon: Icons.home_outlined,
              activeIcon: Icons.home_rounded,
              active: _index == 0,
              onTap: () => _switchTab(0),
            ),
            _NavItem(
              label: 'Wardrobe',
              icon: Icons.checkroom_outlined,
              activeIcon: Icons.checkroom_rounded,
              active: _index == 1,
              onTap: () => _switchTab(1),
            ),
            _NavItem(
              label: 'Outfit',
              icon: Icons.layers_outlined,
              activeIcon: Icons.layers_rounded,
              active: _index == 2,
              onTap: () => _switchTab(2),
            ),
            _NavItem(
              label: 'Profile',
              icon: Icons.person_outline_rounded,
              activeIcon: Icons.person_rounded,
              active: _index == 3,
              onTap: () => _switchTab(3),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = active ? scheme.primary : scheme.secondary;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: 72,
        height: 56,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(active ? activeIcon : icon, size: 22, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                fontSize: 11,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
