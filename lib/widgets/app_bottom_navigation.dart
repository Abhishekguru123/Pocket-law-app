// lib/src/widgets/app_bottom_nav.dart
import 'package:flutter/material.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const AppBottomNav({Key? key, required this.currentIndex, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;          // your accent color
    final unselected = theme.textTheme.bodySmall!.color!.withOpacity(0.6);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Top divider (subtle)
        Container(height: 1, color: theme.dividerColor.withOpacity(0.6)),
        SafeArea(
          top: false,
          child: NavigationBar(
            selectedIndex: currentIndex,
            onDestinationSelected: onTap,
            labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
            height: 64,
            backgroundColor: theme.scaffoldBackgroundColor, // match screen bg
            shadowColor: Colors.transparent,
            indicatorColor: Colors.transparent, // no pill background
            destinations: [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.search_outlined),
                selectedIcon: Icon(Icons.search),
                label: 'Search',
              ),
              NavigationDestination(
                icon: Icon(Icons.bookmark_border),
                selectedIcon: Icon(Icons.bookmark),
                label: 'Saved',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
            // Customize colors via theme
            // backgroundColor: theme.scaffoldBackgroundColor,
            // surfaceTintColor: Colors.transparent,
            // You can theme colors globally, but we can override here:
            // the NavigationBar uses NavigationBarTheme from ThemeData when available.
          ),
        ),
      ],
    );
  }
}
