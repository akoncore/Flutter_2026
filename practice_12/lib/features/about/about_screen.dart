import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../../core/env.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final Future<PackageInfo> _info = PackageInfo.fromPlatform();

  static const _mode = kReleaseMode
      ? 'release'
      : kProfileMode
      ? 'profile'
      : 'debug';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        children: [
          FutureBuilder<PackageInfo>(
            future: _info,
            builder: (_, snapshot) {
              final info = snapshot.data;
              return ListTile(
                title: Text(
                  info == null
                      ? 'Version …'
                      : 'Version ${info.version} (${info.buildNumber})',
                ),
              );
            },
          ),
          const ListTile(title: Text('Build mode'), subtitle: Text(_mode)),
          const ListTile(title: Text('Environment'), subtitle: Text(Env.name)),
          ListTile(
            title: const Text('API host'),
            subtitle: Text(context.read<String>()),
          ),
          ListTile(
            title: const Text('Licences'),
            onTap: () => showLicensePage(context: context),
          ),
        ],
      ),
    );
  }
}
