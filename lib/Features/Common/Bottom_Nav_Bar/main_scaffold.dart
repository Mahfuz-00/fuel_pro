import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../Core/Utils/app_localizations.dart';

enum UserRole { depo, station, vehicle }

class MainScaffold extends StatefulWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  // Brand Design Constants
  static const primaryGreen = Color(0xFF4BAF48);
  static const secondaryBlue = Color(0xFF0A4673);
  static const backgroundColor = Color(0xFFFBFDFB);

  /// Helper to determine the role and current index based on the URL path
  (UserRole, int) _getNavigationState(String location) {
    if (location.startsWith('/station')) {
      int index = 0;
      if (location.contains('stock')) index = 1;
      if (location.contains('profile')) index = 2;
      return (UserRole.station, index);
    } else if (location.startsWith('/vehicle')) {
      int index = 0;
      if (location.contains('fuel')) index = 1;
      if (location.contains('profile')) index = 2;
      return (UserRole.vehicle, index);
    } else {
      // Default to Depo
      int index = 0;
      if (location.contains('stock')) index = 1;
      if (location.contains('profile')) index = 2;
      return (UserRole.depo, index);
    }
  }

  List<_NavItem> _getNavItems(UserRole role) {
    switch (role) {
      case UserRole.station:
        return [
          _NavItem("home", Icons.grid_view_rounded, "/station/home"),
          _NavItem("stock", Icons.local_gas_station_rounded, "/station/stock"),
          _NavItem("profile", Icons.person_2_rounded, "/station/profile"),
        ];
      case UserRole.vehicle:
        return [
          _NavItem("home", Icons.grid_view_rounded, "/vehicle/home"),
          _NavItem("fuel", Icons.ev_station_rounded, "/vehicle/fuel-history"),
          _NavItem("profile", Icons.person_2_rounded, "/vehicle/profile"),
        ];
      default: // Depo
        return [
          _NavItem("home", Icons.grid_view_rounded, "/depo/home"),
          _NavItem("stock", Icons.analytics_rounded, "/depo/stock"),
          _NavItem("profile", Icons.person_2_rounded, "/depo/profile"),
        ];
    }
  }

  String _getTitle(UserRole role, int index, AppLocalizations t) {
    switch (role) {
      case UserRole.station:
        if (index == 1) return t.translate('station_stock');
        if (index == 2) return t.translate('station_profile');
        return t.translate('station_home');

      case UserRole.vehicle:
        if (index == 1) return t.translate('vehicle_fuel');
        if (index == 2) return t.translate('vehicle_profile');
        return t.translate('vehicle_home');

      default: // Depo
        if (index == 1) return t.translate('depo_stock');
        if (index == 2) return t.translate('depo_profile');
        return t.translate('depo_home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);


    // 1. Get current path from GoRouter
    final String location = GoRouterState.of(context).uri.toString();

    // 2. Derive state dynamically from the URL
    final (role, currentIndex) = _getNavigationState(location);
    final items = _getNavItems(role);
    final title = _getTitle(role, currentIndex, t);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.translate('app_name'),
              style: TextStyle(
                  color: primaryGreen,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                  color: secondaryBlue,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5
              ),
            ),
          ],
        ),
      ),
      body: widget.child,
      bottomNavigationBar: _buildBottomNav(items, currentIndex),
    );
  }

  Widget _buildBottomNav(List<_NavItem> items, int currentIndex) {
    final t = AppLocalizations.of(context);

    return SafeArea(
      child: Container(
        height: 68,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 8),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: secondaryBlue,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: secondaryBlue.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final item = items[index];
            final isSelected = index == currentIndex;

            return GestureDetector(
              onTap: () => context.go(item.route),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white.withOpacity(0.12) : Colors.transparent,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.icon,
                      color: isSelected ? primaryGreen : Colors.white.withOpacity(0.4),
                      size: 22,
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 8),
                      Text(
                      t.translate(item.label).toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final String route;
  _NavItem(this.label, this.icon, this.route);
}