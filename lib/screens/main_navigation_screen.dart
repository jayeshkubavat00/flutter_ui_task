import 'package:flutter/material.dart';
import 'package:flutter_ui_task/utils/app_strings.dart';
import 'package:flutter_ui_task/utils/app_text_styles.dart';
import '../widgets/nav_item_widget.dart';
import 'home_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const Center(child: Text(AppStrings.navSearch)),
    const Center(child: Text(AppStrings.navUpload)),
    const Center(child: Text(AppStrings.navReels)),
    const Center(child: Text(AppStrings.navDeals)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        height: 90,
        decoration: AppStyles.bottomNavDecoration,
        child: SafeArea(
          child: ClipRRect(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                NavItem(
                  icon: Icons.storefront,
                  label: AppStrings.navShop,
                  isSelected: _selectedIndex == 0,
                  onTap: () => setState(() => _selectedIndex = 0),
                ),
                NavItem(
                  icon: Icons.search,
                  label: AppStrings.navSearch,
                  isSelected: _selectedIndex == 1,
                  onTap: () => setState(() => _selectedIndex = 1),
                ),
                NavItem(
                  icon: Icons.arrow_upward_rounded,
                  label: AppStrings.navUpload,
                  isSelected: _selectedIndex == 2,
                  onTap: () => setState(() => _selectedIndex = 2),
                ),
                NavItem(
                  icon: Icons.play_circle_outline,
                  label: AppStrings.navReels,
                  isSelected: _selectedIndex == 3,
                  onTap: () => setState(() => _selectedIndex = 3),
                ),
                NavItem(
                  icon: Icons.local_offer_outlined,
                  label: AppStrings.navDeals,
                  isSelected: _selectedIndex == 4,
                  onTap: () => setState(() => _selectedIndex = 4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
