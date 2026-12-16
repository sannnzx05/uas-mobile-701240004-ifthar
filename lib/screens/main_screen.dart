import 'package:flutter/material.dart';

import '../widgets/bottom_navbar.dart';
import 'home/home_screen.dart';
import 'sahur/sahur_screen.dart';
import 'iftar/iftar_screen.dart';
import 'hunting/hunting_screen.dart';
import 'profile/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  static const List<BottomNavItem> _navItems = [
    BottomNavItem(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    BottomNavItem(
      label: 'Sahur',
      icon: Icons.wb_twilight_outlined,
      selectedIcon: Icons.wb_twilight_rounded,
    ),
    BottomNavItem(
      label: 'Iftar',
      icon: Icons.restaurant_outlined,
      selectedIcon: Icons.restaurant_rounded,
    ),
    BottomNavItem(
      label: 'Hunting',
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore_rounded,
    ),
    BottomNavItem(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();

    _pages = [
      HomeScreen(onNavigateTab: _onDestinationSelected),
      const SahurScreen(),
      const IftarScreen(),
      const HuntingScreen(),
      const ProfileScreen(),
    ];
  }

  void _onDestinationSelected(int index) {
    if (index == _selectedIndex) return;

    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: IftharBottomNavbar(
        currentIndex: _selectedIndex,
        onTap: _onDestinationSelected,
        items: _navItems,
      ),
    );
  }
}
