import 'package:flutter/material.dart';

import '../../profile/profile_screen.dart';
import '../../settings/settings_screen.dart';

class UsersAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UsersAppBar({super.key, required this.city});

  final String? city;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  void _push(BuildContext context, Widget screen) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(city == null ? 'Users' : 'Users · $city'),
      actions: [
        IconButton(
          icon: const Icon(Icons.account_circle_outlined),
          tooltip: 'Profile',
          onPressed: () => _push(context, const ProfileScreen()),
        ),
        IconButton(
          icon: const Icon(Icons.settings_outlined),
          tooltip: 'Settings',
          onPressed: () => _push(context, const SettingsScreen()),
        ),
      ],
    );
  }
}
