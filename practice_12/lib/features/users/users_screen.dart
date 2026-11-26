import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../profile/profile_screen.dart';
import '../settings/settings_model.dart';
import '../settings/settings_screen.dart';
import 'user.dart';
import 'user_detail_screen.dart';
import 'users_model.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final settings = context.watch<SettingsModel>();
    final list = model.filtered(settings.city);

    return Scaffold(
      appBar: AppBar(
        title: Text(settings.city == null ? 'Users' : 'Users · ${settings.city}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            tooltip: 'Profile',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          if (model.fromCache && model.items.isNotEmpty)
            MaterialBanner(
              backgroundColor: Theme.of(context).colorScheme.tertiaryContainer,
              leading: const Icon(Icons.cloud_off),
              content: const Text('Saved data · no connection'),
              actions: [
                TextButton(
                  onPressed: model.loading ? null : () => model.load(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          if (model.loading && model.items.isNotEmpty)
            const LinearProgressIndicator(),
          Expanded(child: _body(context, model, list, settings.city)),
        ],
      ),
    );
  }

  Widget _body(
    BuildContext context,
    UsersModel model,
    List<User> list,
    String? city,
  ) {
    if (model.loading && model.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (model.error != null && model.items.isEmpty) {
      // saved == null and no network: the honest Offline screen, not an empty list.
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off, size: 64),
              const SizedBox(height: 16),
              Text('Offline', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              const Text('No connection and nothing saved yet.'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => model.load(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    if (list.isEmpty) {
      return Center(child: Text('No users in ${city ?? 'the list'}'));
    }
    return ListView.separated(
      itemCount: list.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (_, i) {
        final u = list[i];
        return ListTile(
          leading: CircleAvatar(child: Text(u.initial)),
          title: Text(u.name),
          subtitle: Text('${u.city} · ${u.email}'),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => UserDetailScreen(user: u)),
          ),
        );
      },
    );
  }
}
