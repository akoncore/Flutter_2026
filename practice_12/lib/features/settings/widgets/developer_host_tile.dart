import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/env.dart';
import '../settings_model.dart';

/// Debug builds only. The new host applies after the app is restarted.
class DeveloperHostTile extends StatelessWidget {
  const DeveloperHostTile({super.key});

  static const _hosts = ['jsonplaceholder.typicode.com', 'example.invalid'];

  @override
  Widget build(BuildContext context) {
    final saved = context.watch<SettingsModel>().devHost;
    return ListTile(
      title: const Text('Developer: API host'),
      subtitle: Text('${saved ?? Env.host} · restart to apply'),
      trailing: PopupMenuButton<String>(
        onSelected: context.read<SettingsModel>().setDevHost,
        itemBuilder: (_) => [
          for (final h in _hosts) PopupMenuItem(value: h, child: Text(h)),
        ],
      ),
    );
  }
}
