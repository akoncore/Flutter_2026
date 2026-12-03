import 'package:flutter/material.dart';

class UsersEmptyView extends StatelessWidget {
  const UsersEmptyView({super.key, required this.city});

  final String? city;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('No users in ${city ?? 'the list'}'));
  }
}
