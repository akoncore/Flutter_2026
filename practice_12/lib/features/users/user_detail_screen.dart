import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/storage/secure_store.dart';
import 'user.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.user});

  final User user;

  /// launchUrl returns false when no app can open the link: always check it.
  Future<void> _open(BuildContext context, Uri uri) async {
    final messenger = ScaffoldMessenger.of(context);
    var ok = false;
    try {
      ok = await launchUrl(uri);
    } on Exception {
      ok = false;
    }
    if (!ok) {
      messenger.showSnackBar(const SnackBar(content: Text('No app can open this')));
    }
  }

  Future<void> _copyToken(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final token = await context.read<SecureStore>().readToken();
    if (token == null) return;
    await Clipboard.setData(ClipboardData(text: token)); // never printed
    messenger.showSnackBar(const SnackBar(content: Text('Token copied')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: ListView(
        children: [
          ListTile(leading: const Icon(Icons.location_city), title: Text(user.city)),
          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: Text(user.email),
            onTap: () => _open(context, Uri(scheme: 'mailto', path: user.email)),
          ),
          ListTile(
            leading: const Icon(Icons.phone_outlined),
            title: Text(user.phone),
            onTap: () => _open(context, Uri(scheme: 'tel', path: user.phoneDigits)),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(user.website),
            // Without the scheme launchUrl returns false and nothing opens.
            onTap: () => _open(context, Uri.parse('https://${user.website}')),
          ),
          if (kDebugMode)
            Padding(
              padding: const EdgeInsets.all(16),
              child: OutlinedButton.icon(
                icon: const Icon(Icons.copy),
                label: const Text('Copy token to clipboard'),
                onPressed: () => _copyToken(context),
              ),
            ),
        ],
      ),
    );
  }
}
