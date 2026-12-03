import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../users/users_model.dart';
import '../settings_model.dart';

class CityFilterField extends StatelessWidget {
  const CityFilterField({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsModel>();
    final cities = context.watch<UsersModel>().cities;
    // A saved city that is not in the loaded list must not crash the dropdown.
    final selected = cities.contains(settings.city) ? settings.city : null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: DropdownButtonFormField<String?>(
        initialValue: selected,
        decoration: const InputDecoration(
          labelText: 'City filter',
          border: OutlineInputBorder(),
        ),
        items: [
          const DropdownMenuItem<String?>(
            value: null,
            child: Text('All cities'),
          ),
          for (final c in cities)
            DropdownMenuItem<String?>(value: c, child: Text(c)),
        ],
        onChanged: settings.setCity,
      ),
    );
  }
}
