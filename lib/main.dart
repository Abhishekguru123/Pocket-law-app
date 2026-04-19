import 'package:flutter/material.dart';
import 'package:LawEase/screens/search/homeshell.dart';
import 'package:LawEase/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'core/helpers/theme_notifier.dart';

void main() => runApp(
  ChangeNotifierProvider(create: (_) => ThemeNotifier(), child: const MyApp()),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LawEase',
      theme: buildLightTheme(), // from app_theme.dart
      darkTheme: buildDarkTheme(),
      themeMode: themeNotifier.mode,

      home: HomeShell(),
    );
  }
}
