
import 'package:flutter/material.dart';
import 'package:spp/presentation/screens/bluetooth_screen.dart';
import 'package:spp/presentation/screens/dashboard_screen.dart';
import 'package:spp/presentation/screens/network_screen.dart';
import 'package:spp/presentation/screens/serial_screen.dart';
import 'package:spp/presentation/screens/settings_screen.dart';
import 'package:spp/presentation/widgets/nav_rail.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    SerialScreen(),
    BluetoothScreen(),
    NetworkScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SPP - Static Profitful Product'),
      ),
      body: Row(
        children: <Widget>[
          AppNavRail(
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: _screens[_selectedIndex],
          ),
        ],
      ),
      bottomNavigationBar: const BottomAppBar(
        child: Text('Status: OK', textAlign: TextAlign.center),
      ),
    );
  }
}
