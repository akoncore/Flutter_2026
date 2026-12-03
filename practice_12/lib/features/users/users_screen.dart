import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../settings/settings_model.dart';
import 'users_model.dart';
import 'widgets/offline_banner.dart';
import 'widgets/users_app_bar.dart';
import 'widgets/users_body.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final city = context.watch<SettingsModel>().city;

    return Scaffold(
      appBar: UsersAppBar(city: city),
      body: Column(
        children: [
          if (model.fromCache && model.items.isNotEmpty)
            OfflineBanner(onRetry: model.loading ? null : model.load),
          if (model.loading && model.items.isNotEmpty)
            const LinearProgressIndicator(),
          Expanded(child: UsersBody(city: city)),
        ],
      ),
    );
  }
}
