import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../users_model.dart';
import 'user_tile.dart';
import 'users_empty_view.dart';
import 'users_error_view.dart';

class UsersBody extends StatelessWidget {
  const UsersBody({super.key, required this.city});

  final String? city;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    if (model.loading && model.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    final error = model.error;
    if (error != null && model.items.isEmpty) {
      return UsersErrorView(error: error, onRetry: model.load);
    }
    final list = model.filtered(city);
    if (list.isEmpty) return UsersEmptyView(city: city);
    return ListView.separated(
      itemCount: list.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (_, i) => UserTile(user: list[i]),
    );
  }
}
