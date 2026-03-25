import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.star_rate),
            title: const Text('Rate Us'),
            subtitle: const Text('Enjoying Tap the Color? Leave a review!'),
            onTap: () async {
              final inAppReview = InAppReview.instance;
              if (await inAppReview.isAvailable()) {
                await inAppReview.requestReview();
              } else {
                await inAppReview.openStoreListing(appStoreId: 'YOUR_APP_STORE_ID');
              }
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.apps),
            title: const Text('More Apps'),
            subtitle: const Text('Check out our other apps on the Play Store!'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Coming soon!')),
              );
            },
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Version'),
            subtitle: Text('1.0.0'),
          ),
        ],
      ),
    );
  }
}
