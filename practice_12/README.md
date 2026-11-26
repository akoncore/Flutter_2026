# Practice 12 — Survive a Restart

Continues the Practice 11 users app (jsonplaceholder `/users`). The repo contains `lib/`, `pubspec.yaml`,
`analysis_options.yaml`, `NOTES.md` and `platform_snippets/`.

## Set up (once)
```bash
flutter create --org kz.kbtu --project-name users_app .   # adds android/ ios/ in this folder
# keep our pubspec.yaml / analysis_options.yaml / lib/ (flutter create does not overwrite lib/ files we have)
flutter pub add shared_preferences flutter_secure_storage path_provider image_picker permission_handler url_launcher
```
Then apply `platform_snippets/AndroidManifest.xml.snippet` and `platform_snippets/Info.plist.snippet`
(manifest permission + `<queries>`, plist keys, Podfile `PERMISSION_CAMERA=1`, Android `minSdk 23`).

```bash
dart format .
flutter analyze        # expect: No issues found!
flutter run
grep -rn "package:http" lib   # only lib/main.dart and lib/core/api_client.dart
```

## Still to do on your machine
- Fill the **[CHECK]** items in `NOTES.md` from pub.dev and `pubspec.lock`.
- Run the "break it on purpose" experiments and the airplane-mode / permission tests.
- Commit `screenshot_offline_banner.png` and `screenshot_permission_dialog.png` (must be real screenshots from your emulator), and `pubspec.lock`.
