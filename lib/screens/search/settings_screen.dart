import 'package:flutter/material.dart';
import 'package:LawEase/screens/search/privacy_terms_screen.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../core/helpers/theme_notifier.dart';
import 'about_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _version = '';

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() => _version = '${info.version}+${info.buildNumber}');
  }

  Future<void> _rateApp() async {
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
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    final current = themeNotifier.mode;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const Text(
            'Appearance',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          Card(
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  title: Text(
                    'System Default',
                    style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFFE6EEF6) // dark mode
                          : Color(0xFF1F2937),
                    ),
                  ),
                  value: ThemeMode.system,
                  groupValue: current,
                  onChanged: (v) =>
                      themeNotifier.setMode(v ?? ThemeMode.system),
                ),
                RadioListTile<ThemeMode>(
                  title: Text(
                    'Light',
                    style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFFE6EEF6) // dark mode
                          : Color(0xFF1F2937),
                    ),
                  ),
                  value: ThemeMode.light,
                  groupValue: current,
                  onChanged: (v) => themeNotifier.setMode(v ?? ThemeMode.light),
                ),
                RadioListTile<ThemeMode>(
                  title: Text(
                    'Dark',
                    style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFFE6EEF6) // dark mode
                          : Color(0xFF1F2937),
                    ),
                  ),
                  value: ThemeMode.dark,
                  groupValue: current,
                  onChanged: (v) => themeNotifier.setMode(v ?? ThemeMode.dark),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          const Text('About', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),

          Card(
            child: ListTile(
              title: Text(
                'About LawEase',
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFE6EEF6) // dark mode
                      : Color(0xFF1F2937),
                ),
              ),
              subtitle: Text(
                'Version: ${_version.isEmpty ? '...' : _version}',
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFB9C6D9) // dark mode
                      : Color(0xFF4B5563),
                ),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AboutScreen()),
              ),
            ),
          ),

          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: Text(
                'Privacy Policy & Terms',
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFE6EEF6) // dark mode
                      : Color(0xFF1F2937),
                ),
              ),
              subtitle: Text(
                'Read our privacy policy and terms of use',
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFB9C6D9) // dark mode
                      : Color(0xFF4B5563),
                ),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PrivacyTermsScreen()),
              ),
            ),
          ),

          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: Text(
                'Rate this app',
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFE6EEF6) // dark mode
                      : Color(0xFF1F2937),
                ),
              ),
              subtitle: Text(
                'Give us feedback on Play Store',
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFB9C6D9) // dark mode
                      : Color(0xFF4B5563),
                ),
              ),
              trailing: const Icon(Icons.star_border),
              onTap: _rateApp,
            ),
          ),

          const SizedBox(height: 24),
          const Text('Contact', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              title: Text(
                'Contact Us',
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFE6EEF6) // dark mode
                      : Color(0xFF1F2937),
                ),
              ),
              //subtitle: Text(
              //'Abhishek Yadav',
              //style: TextStyle(
              //color: Theme.of(context).brightness == Brightness.dark
              //  ? Color(0xFFB9C6D9) // dark mode
              //: Color(0xFF4B5563),
              //),
              // ),
              trailing: IconButton(
                icon: const Icon(Icons.email_outlined),
                onPressed: () {
                  // open email client - change email as needed
                  final mail = Uri.parse(
                    'mailto:ay9420179@gmail.com?subject=LawEase%20Support',
                  );
                  launchUrl(mail);
                },
              ),
            ),
          ),

          const SizedBox(height: 60),
          Center(
            child: Text(
              '© ${DateTime.now().year} LawEase',
              style: const TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
