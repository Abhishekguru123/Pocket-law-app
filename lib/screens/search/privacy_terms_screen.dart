import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class PrivacyTermsScreen extends StatelessWidget {
  const PrivacyTermsScreen({super.key});

  // Replace with your real support email before releasing
   static const String _supportEmail = 'ay9420179@gmail.com';

  // --- Use the policy + terms text we prepared earlier ---
  // You can also put these strings in asset files (assets/privacy.txt / assets/terms.txt)
  // and load via rootBundle.loadString(...) if you prefer.
  static const String privacyPolicy =
      '''
Privacy Policy — LawEase

Last Updated: January 2025

Welcome to LawEase.

Your privacy is important to us. This Privacy Policy explains how our app handles your data, what we do (and DO NOT do) with it, and how you stay in control.

1. Information We Do NOT Collect

LawEase is designed to work completely offline.
We do NOT collect, store, or share:
- Personal information (name, email, phone number, etc.)
- Device identifiers
- Location data
- Usage analytics
- Search history
- Any sensitive personal data

We do not run a server that receives or stores user information. Everything you do inside the app stays strictly on your device.

2. Information Stored Locally on Your Device

The app stores a small amount of data only on your device, including:
- Bookmarked sections
- Theme settings (light/dark mode)
- App preferences (font size, etc.)

This information:
✔ Never leaves your device
✔ Is not visible to us
✔ Can be deleted anytime by uninstalling the app or clearing app storage

3. No Third-Party Data Sharing

LawEase does not use:
- Third-party analytics
- Advertising trackers
- Cloud syncing
- Social login services

We do not share data with any third party, advertiser, organization, or government entity.

4. Optional External Actions

LawEase may allow you to:
4.1 Share Content (using share button)
When you press the Share button, your device opens the system’s share sheet.
LawEase does not receive any of the information you share.

4.2 Rate the App
If you tap "Rate on Play Store," your device opens the Play Store app.
We do not collect anything from it.

5. Children’s Privacy

LawEase is safe for use by people of all ages, including minors.
We knowingly do not collect information from children.

6. Security

Since we do not collect personal data, there is no server-side risk.
All data stays securely on your device, under your control.

7. Changes to This Privacy Policy

We may update this policy if the app introduces new features (such as cloud sync or login).
Any change will be reflected here with a new “Last Updated” date.

8. Contact Us

If you have questions about privacy, feel free to reach out:
Email: $_supportEmail
''';

  static const String termsOfUse =
      '''
Terms of Use — LawEase

Last Updated: January 2026

By using LawEase, you agree to the following Terms of Use. Please read them carefully.

1. Purpose of the App

LawEase is created to provide:
- Simplified explanations of legal concepts
- Official definitions
- Real-world examples
- Educational and informational content

The app is not intended to replace professional legal advice.

2. No Legal Liability or Professional Advice

LawEase is not a law firm, nor does it provide legal advice.

You agree that:
- Information inside the app may not be 100% accurate, complete, or up to date.
- You should consult a qualified lawyer for any legal matter.
- The developer is not responsible for decisions made based on app content.

3. User Responsibilities

By using the app, you agree that you will:
- Use the app only for lawful, personal, and educational purposes
- Not misuse, hack, modify, or reverse-engineer the app
- Not republish the app’s text without permission (except fair use via sharing)

4. Intellectual Property

All content provided inside LawEase:
- Text explanations
- Examples
- App design
- UI elements

is the intellectual property of the developer (unless marked as public domain or official law text).

Users may view, read, and share text, but may not:
- Copy the entire database
- Sell the content
- Use it commercially without permission

5. App Availability

We do not guarantee:
- The app will always be available
- The app will always work without bugs
- The content will always be updated

The app may be modified, updated, or discontinued at any time.

6. Limitation of Liability

To the maximum extent allowed by law:
- The developer is not liable for any loss, damage, or misunderstanding caused by use of the app.
- Users rely on the app content at their own risk.

7. Updates and Changes

We may modify these Terms at any time.
Your continued use of the app means you accept the new Terms.

8. Contact

For questions about the Terms or app usage:
Email: $_supportEmail
''';

  /// Combine both documents when user wants to copy/share
  String _combinedText() => '$privacyPolicy\n\n$termsOfUse';

  Future<void> _copyToClipboard(BuildContext context, String text) async {
    // import Clipboard from services only when needed
    final data = ClipboardData(text: text);
    await Clipboard.setData(data);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Copied to clipboard')));
  }

  Future<void> _shareText(BuildContext context, String text) async {
    try {
      // fire-and-forget share; no await that could hang the app
      Share.share(text, subject: 'Privacy Policy & Terms — LawEase');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Share sheet opened')));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open share dialog')),
      );
    }
  }

  // Future<void> _openEmail(BuildContext context) async {
  //   final uri = Uri(
  //     scheme: 'mailto',
  //     path: _supportEmail,
  //     queryParameters: {'subject': 'LawEase — Privacy / Terms question'},
  //   );
  //   if (await canLaunchUrl(uri)) {
  //     await launchUrl(uri);
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Unable to open email client')),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final combined = _combinedText();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy & Terms'),
        actions: [
          IconButton(
            tooltip: 'Copy',
            icon: const Icon(Icons.copy_outlined),
            onPressed: () => _copyToClipboard(context, combined),
          ),
          IconButton(
            tooltip: 'Share',
            icon: const Icon(Icons.share_outlined),
            onPressed: () => _shareText(context, combined),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Privacy Policy',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFE6EEF6) // dark mode
                      : Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 8),
              SelectableText(
                privacyPolicy,
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFB9C6D9) // dark mode
                      : Color(0xFF4B5563),
                ),
              ),

              const SizedBox(height: 18),
              Text(
                'Terms of Use',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFE6EEF6) // dark mode
                      : Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 8),
              SelectableText(
                termsOfUse,
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xFFB9C6D9) // dark mode
                      : Color(0xFF4B5563),
                ),
              ),

              const SizedBox(height: 52),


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
