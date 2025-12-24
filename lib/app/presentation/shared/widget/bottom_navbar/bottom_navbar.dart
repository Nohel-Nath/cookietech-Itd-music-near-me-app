
import 'package:music_near_me/app/presentation/shared/widget/bottom_navbar/bottom_nav_view_model.dart';



import 'package:flutter/material.dart';

import '../../../../core/state_management/builders/state_builder.dart';

class BottomNavBar extends StatelessWidget {
  final BottomNavViewModel viewModel;

  const BottomNavBar({
    required this.viewModel,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return StateBuilder(
      state: viewModel.selectedIndex,
      builder: (BuildContext context, value,_) {
        return NavigationBar(
          selectedIndex: value,
          onDestinationSelected: viewModel.setSelectedIndex,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.search),
              label: 'Order',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings),
              label: 'Profile',
            ),
          ],
        );
      },
    );
  }
}
