import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../settings/settings_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _say(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _pick(ImageSource source) async {
    final settings = context.read<SettingsModel>();
    final XFile? picked;
    try {
      picked = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1024,
        imageQuality: 85,
      );
    } on PlatformException {
      if (mounted) _say('Could not open the ${source.name}');
      return;
    }
    if (picked == null) return; // Cancel: the feature keeps working without it
    if (!mounted) return;

    // The picker's file lives in a cache: copy it to Documents.
    final dir = await getApplicationDocumentsDirectory();
    final dest = await File(picked.path).copy('${dir.path}/avatar.jpg');
    await FileImage(dest).evict(); // same path, new bytes
    await settings.setAvatarPath(dest.path);
  }

  Future<void> _takePhoto() async {
    // At the moment of the tap, never in initState.
    final status = await Permission.camera.request();
    if (!mounted) return;
    switch (status) {
      case PermissionStatus.granted:
      case PermissionStatus.limited:
      case PermissionStatus.provisional:
        await _pick(ImageSource.camera);
      case PermissionStatus.denied:
        _say('The camera is needed to take a photo. You can still choose one from the gallery.');
      case PermissionStatus.permanentlyDenied:
      case PermissionStatus.restricted:
        await _showSettingsDialog();
    }
  }

  Future<void> _showSettingsDialog() {
    return showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Camera is turned off'),
        content: const Text(
          'To take a photo, allow the camera for this app in Settings. '
          'You can still choose a photo from the gallery.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Not now'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await openAppSettings();
            },
            child: const Text('Open settings'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final path = context.watch<SettingsModel>().avatarPath;
    final file = (path != null && File(path).existsSync()) ? File(path) : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 64,
              backgroundImage: file == null ? null : FileImage(file),
              child: file == null ? const Text('Me', style: TextStyle(fontSize: 32)) : null,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Choose photo'),
              onPressed: () => _pick(ImageSource.gallery),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.photo_camera_outlined),
              label: const Text('Take photo'),
              onPressed: _takePhoto,
            ),
          ],
        ),
      ),
    );
  }
}
