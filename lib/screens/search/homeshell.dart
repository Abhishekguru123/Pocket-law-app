import 'package:flutter/material.dart';
import 'package:LawEase/screens/search/bookmarks_screen.dart';
import 'package:LawEase/screens/search/settings_screen.dart';
import '../../widgets/app_bottom_navigation.dart';
import 'home_screen.dart';
import 'search_screen.dart';

class HomeShell extends StatefulWidget {
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    SearchScreen(),
    BookmarksScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),

      // Use your custom bottom navigation bar
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (value) {
          setState(() => _index = value);
        },
      ),
    );
  }
}
