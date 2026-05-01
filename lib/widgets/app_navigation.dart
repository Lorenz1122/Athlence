import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class AthlenceBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AthlenceBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppTheme.primaryOrange, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryOrange.withAlpha(38),
            blurRadius: 20,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.calendar_today_outlined,
              activeIcon: Icons.calendar_today,
              label: 'Tracker',
              isActive: currentIndex == 0,
              onTap: () => onTap(0),
            ),
            _NavItem(
              icon: Icons.bar_chart_outlined,
              activeIcon: Icons.bar_chart,
              label: 'Dashboard',
              isActive: currentIndex == 1,
              onTap: () => onTap(1),
            ),
            _NavItem(
              icon: Icons.emoji_events_outlined,
              activeIcon: Icons.emoji_events,
              label: 'Analyse',
              isActive: currentIndex == 2,
              onTap: () => onTap(2),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        decoration: BoxDecoration(
          color: isActive
              ? AppTheme.primaryOrange.withAlpha(38)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                isActive ? activeIcon : icon,
                key: ValueKey(isActive),
                color: isActive ? AppTheme.primaryOrange : AppTheme.textMuted,
                size: 22,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.manrope(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                color: isActive ? AppTheme.primaryOrange : AppTheme.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Scaffold wrapper with properly positioned tab bar
class AthlenceScaffold extends StatefulWidget {
  final int currentIndex;
  final Widget body;
  final String? title;

  const AthlenceScaffold({
    super.key,
    required this.currentIndex,
    required this.body,
    this.title,
  });

  @override
  State<AthlenceScaffold> createState() => _AthlenceScaffoldState();
}

class _AthlenceScaffoldState extends State<AthlenceScaffold> {
  static const double _tabBarHeight = 72.0;
  // Increased bottom offset to move tab bar further up
  static const double _tabBarBottomPadding = 36.0;

  void _onNavTap(int index) {
    final routes = [
      AppRoutes.trackerScreen,
      AppRoutes.dashboardScreen,
      AppRoutes.analyseSportSelectionScreen,
    ];
    if (index != widget.currentIndex) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        routes[index],
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final navHeight = _tabBarHeight + _tabBarBottomPadding + bottomInset;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          // Main content with bottom padding for tab bar
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.only(bottom: navHeight),
              child: widget.body,
            ),
          ),
          // Tab bar sits further up from the bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: _tabBarBottomPadding + bottomInset,
            child: AthlenceBottomNav(
              currentIndex: widget.currentIndex,
              onTap: _onNavTap,
            ),
          ),
        ],
      ),
    );
  }
}
