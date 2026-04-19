import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String _version = '';
  final String _supportEmail =
      'ay9420179@gmail.com'; // replace with your real email

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      setState(() {
        _version = '${info.version}+${info.buildNumber}';
      });
    } catch (_) {
      // ignore — show blank or fallback
      setState(() {
        _version = '';
      });
    }
  }


  Widget _heading(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 18.0, bottom: 8.0),
      child: Text(
        text,
        style: TextStyle(
          color: Theme.of(context).brightness == Brightness.dark
              ? Color(0xFFE6EEF6) // dark mode
              : Color(0xFF1F2937),
        ),
      ),
    );
  }

  Widget _body(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Theme.of(context).brightness == Brightness.dark
            ? Color(0xFFB9C6D9) // dark mode
            : Color(0xFF4B5563),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App title & version
              Text(
                'LawEase',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _version.isEmpty ? 'Version: —' : 'Version: $_version',
                style: const TextStyle(color: Colors.grey),
              ),

              // Short intro
              const SizedBox(height: 18),
              _body(
                'LawEase is a modern legal reference app designed to make important laws easy to read, understand, and access. '
                'Each legal section includes the official definition, a simple explanation, and practical examples—helping users learn and remember laws effortlessly.',
              ),

              // Purpose
              _heading('Why LawEase Exists'),
              _body(
                'Legal information can be complicated and hard to understand. LawEase solves this by presenting clear, simplified, and well-organized content that anyone can use—students, professionals, and everyday citizens alike.',
              ),

              // Features
              _heading('What You Can Do'),
              _body(
                '- Browse laws by category\n'
                '- Read official definitions with clear explanations\n'
                '- Explore real-world examples\n'
                '- Search by keywords, sections, or categories\n'
                '- Bookmark important sections for quick access\n'
                '- Enjoy a clean, distraction-free reading experience',
              ),

              // Privacy
              _heading('Privacy'),
              _body(
                'LawEase does not collect or share personal user data. Bookmarks and preferences are stored locally on your device. '
                'If you plan to add sync or cloud features later, users will be asked explicitly and given full control.',
              ),

              // Developer
              //_heading('Developer'),
              //_body('LawEase is developed by Abhishek Yadav with a focus on clarity, usability, and high-quality educational content.'),

              // Contact
              _heading('Contact & Support'),
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                    height: 1.6,
                  ),
                  children: [
                    TextSpan(
                      text: 'For support or feedback, email ay9420179@gmail.com',
                      style: TextStyle(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Color(0xFFB9C6D9) // dark mode
                            : Color(0xFF4B5563),
                      ),
                    ),
                    // TextSpan(
                    //   text: _supportEmail,
                    //   style: const TextStyle(
                    //     color: Colors.blue,
                    //     decoration: TextDecoration.underline,
                    //   ),
                    //   recognizer: TapGestureRecognizer()
                    //     ..onTap = _openEmailClient,
                    // ),
                    const TextSpan(text: '.'),
                  ],
                ),
              ),

              // Mission
              _heading('Mission'),
              _body(
                'To empower people with easy access to laws — because knowledge of your rights is your strongest power.',
              ),

              const SizedBox(height: 26),

              // Footer / copyright
              Center(
                child: Text(
                  '© ${DateTime.now().year} LawEase',
                  style: const TextStyle(color: Colors.grey),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
