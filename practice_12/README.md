# Users

A Flutter users directory with offline cache, secure sign-in and a profile photo.

## Set up (once)
```bash
flutter create --platforms=android,ios --org kz.akoncore --project-name users_app .
git diff --stat          # check that lib/, pubspec.yaml and README.md were not replaced
flutter pub get
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```
Then apply the three files in `platform_snippets/` and set the app name to `Users`
(`android:label` in AndroidManifest.xml, `CFBundleDisplayName` in Info.plist).

## Run
```bash
flutter run
flutter run --dart-define=USE_FAKES=true
flutter run --dart-define-from-file=env/local.json
flutter build apk --release --dart-define-from-file=env/prod.json
```

## Release
```bash
flutter build apk --release --split-per-abi --obfuscate \
  --split-debug-info=build/symbols --dart-define-from-file=env/prod.json
mkdir -p releases/1.0.1+2
cp build/app/outputs/flutter-apk/app-arm64-v8a-release.apk releases/1.0.1+2/
cp -r build/symbols releases/1.0.1+2/
flutter build appbundle --release --dart-define-from-file=env/prod.json
keytool -printcert -jarfile releases/1.0.1+2/app-arm64-v8a-release.apk
```

## Pre-release checklist
Replace these with the lecture's fourteen boxes. Tick a box only after doing it, and add its proof.

- [ ] applicationId is mine
- [ ] version bumped in pubspec
- [ ] signed with my key
- [ ] no key in git history
- [ ] env/prod.json used
- [ ] icon, splash and app name
- [ ] INTERNET in the main manifest
- [ ] obfuscated, symbols archived
- [ ] installed from the file on a real phone, mobile data
- [ ] airplane-mode launch shows the saved list
- [ ] denied camera permission handled
- [ ] About shows 1.0.1 (2), release, prod, host
- [ ] GitHub Release v1.0.1 with the arm64 APK
- [ ] analyze, format, test and layer check clean

## Quality checks
Paste the real output of each command here.

```
flutter analyze
dart format .
flutter test
sh tool/check_layers.sh
```
