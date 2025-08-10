
import 'package:flutter/material.dart';

class AppNavRail extends StatefulWidget {
  const AppNavRail({super.key, required this.onDestinationSelected});

  final ValueChanged<int> onDestinationSelected;

  @override
  State<AppNavRail> createState() => _AppNavRailState();
}

class _AppNavRailState extends State<AppNavRail> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (index) {
        setState(() {
          _selectedIndex = index;
        });
        widget.onDestinationSelected(index);
      },
      labelType: NavigationRailLabelType.all,
      destinations: const <NavigationRailDestination>[
        NavigationRailDestination(
          icon: Icon(Icons.dashboard_outlined),
          selectedIcon: Icon(Icons.dashboard),
          label: Text('Dashboard'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.cable_outlined),
          selectedIcon: Icon(Icons.cable),
          label: Text('Serial'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.bluetooth_outlined),
          selectedIcon: Icon(Icons.bluetooth),
          label: Text('Bluetooth'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.lan_outlined),
          selectedIcon: Icon(Icons.lan),
          label: Text('Network'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings),
          label: Text('Settings'),
        ),
      ],
    );
  }
}
