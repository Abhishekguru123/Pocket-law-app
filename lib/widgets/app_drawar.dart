import 'dart:io';

import 'package:flutter/material.dart';
import 'package:LawEase/screens/search/about_screen.dart';
import 'package:LawEase/screens/search/bookmarks_screen.dart';
import 'package:LawEase/screens/search/category_list_screen.dart';
import 'package:LawEase/screens/search/search_screen.dart';
import 'package:LawEase/screens/search/settings_screen.dart';

import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});
  static final String _playStoreLink =
      'https://play.google.com/store/apps/details?id=com.abhishekyadav.lawease';
  static final String _appStoreLink = 'https://apps.apple.com/app/idXXXXXXXXX';
  static final String _webDownloadLink = 'https://yourwebsite.com/download';

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String getAppLink() {
    try {
      if (Platform.isAndroid) return AppDrawer._playStoreLink;
      if (Platform.isIOS) return AppDrawer._appStoreLink;
    } catch (_) {
      // Platform check may fail on web; fall back to web link
    }
    return AppDrawer._webDownloadLink;
  }

  Future<void> _shareApp(BuildContext context) async {
    final link = getAppLink();

    final shareText =
        "LawEase App\n\nHelpful for legal references.\nDownload here:\n$link";

    try {
      // FIRE AND FORGET — no await, no snackbar, completely safe
      await Share.share(shareText, subject: "LawEase app");
    } catch (e) {
      // DO NOTHING — no Scaffold calls allowed here
    }
  }

  Future<void> _rateApp(BuildContext context) async {
    // Replace this package name with your real package id
    const packageName = 'com.abhishekyadav.lawease';
    final urlAndroid = Uri.parse(
      'https://play.google.com/store/apps/details?id=$packageName',
    );
    if (await canLaunchUrl(urlAndroid)) {
      await launchUrl(urlAndroid, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open Play Store')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // UserAccountsDrawerHeader(
            //   accountName: Text(
            //     "Abhishek Yadav",
            //     style: Theme.of(context).textTheme.titleMedium,
            //   ),
            //   accountEmail: Text(
            //     "ay9420179@gmail.com",
            //     style: Theme.of(context).textTheme.bodyMedium,
            //   ),
            //   decoration: BoxDecoration(
            //     color: Color(0xFF0B6EFD),
            //   ),
            //   currentAccountPicture: CircleAvatar(
            //     backgroundColor: Colors.white,
            //     child: Text(
            //       "A",
            //       style: TextStyle(
            //         fontSize: 22,
            //         color: Theme.of(context).colorScheme.primary,
            //         fontWeight: FontWeight.bold,
            //       ),
            //     ),
            //   ),
            // ),

            // const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _drawerItem(
                    context,
                    icon: Icons.home,
                    label: "Home",
                    onTap: () => Scaffold.of(context).closeDrawer(),
                  ),
                  _drawerItem(
                    context,
                    icon: Icons.bookmark,
                    label: "Bookmarks",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookmarksScreen(),
                      ),
                    ),
                  ),
                  _drawerItem(
                    context,
                    icon: Icons.category,
                    label: "Categories",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CategoryListScreen(),
                      ),
                    ),
                  ),
                  _drawerItem(
                    context,
                    icon: Icons.search,
                    label: "Search",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SearchScreen(autoFocus: true),
                      ),
                    ),
                  ),
                  _drawerItem(
                    context,
                    icon: Icons.settings,
                    label: "Settings",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SettingsScreen()),
                    ),
                  ),
                  _drawerItem(
                    context,
                    icon: Icons.info,
                    label: "About",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AboutScreen()),
                    ),
                  ),
                  _drawerItem(
                    context,
                    icon: Icons.share,
                    label: "Share app",
                    onTap: () {
                      _shareApp(context);

                      // Call share AFTER drawer animation finishes
                    },
                  ),
                  _drawerItem(
                    context,
                    icon: Icons.star_rate,
                    label: "Rate app",
                    onTap: () {
                      _rateApp(context);
                    },
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                "1.0.0+1  |  Privacy",
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔵 Drawer ListTile Builder
  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).iconTheme.color),
      title: Text(label, style: Theme.of(context).textTheme.titleMedium),

      // These theme colors come from listTileTheme in your app_theme.dart
      hoverColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
      selectedTileColor: Theme.of(
        context,
      ).colorScheme.primary.withValues(alpha: 0.12),

      onTap: () {
        Navigator.pop(context); // close drawer
        onTap();
      },
    );
  }
}
