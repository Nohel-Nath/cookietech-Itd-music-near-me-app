
import 'package:music_near_me/app/presentation/modules/landing/models/nav_item_data.dart';
import 'package:music_near_me/app/presentation/modules/landing/widget/custom_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Shell navigation screen that hosts the bottom navigation bar
/// and displays the current route's screen using StatefulShellRoute
class LandingScreen extends StatelessWidget {

  final List<NavItemData> navItems;

  /// Creates a LandingScreen
  const LandingScreen({
    super.key,
    required this.navigationShell,
    required this.navItems,
  });

  /// The navigation shell provided by the StatefulShellRoute
  final StatefulNavigationShell navigationShell;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('landing_screen'),
      body: navigationShell,
      bottomNavigationBar: AnimatedBottomNavBar(
        selectedIndex: navigationShell.currentIndex,
        onItemTapped: _onTabTapped,
        navItems: navItems,
      ),

    );
  }

  /// Handler for when a tab is tapped
  void _onTabTapped(int index) {
    // Only navigate if we're not already at this index
    if (navigationShell.currentIndex != index) {
      // Use goBranch to navigate to the tab at the specified index
      navigationShell.goBranch(
        index,
        // This is a synchronous navigation, so we don't need to use initialLocation
        initialLocation: index == navigationShell.currentIndex,
      );
    }
  }
}
