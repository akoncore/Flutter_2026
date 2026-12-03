# NOTES.md — Practice 12: Survive a Restart

> Items marked **[CHECK]** are numbers that change over time (release month, pub points, open issues).
> Open the package page, read the value, replace the marker. Say each verdict out loud before the defence.

## Level 1 — Six package verdicts
Order: publisher, last release, platforms, pub points, issues vs. commits, dependencies, licence.

1. **shared_preferences** — Verified publisher flutter.dev, last release **[CHECK month year]**, all six platforms, **[CHECK]**/160 points, actively maintained in flutter/packages (issues **[CHECK]** open vs. recent commits), depends only on its own platform-interface packages, BSD-3-Clause: safe for settings, not for secrets.
2. **flutter_secure_storage** — Publisher **[CHECK: verified publisher name]**, last release **[CHECK]**, Android/iOS/macOS/Linux/Windows/web, **[CHECK]**/160 points, issues **[CHECK]** vs. commits **[CHECK]**, depends on platform packages (Keychain / Keystore wrappers), BSD-3-Clause: the right place for the token, with known platform quirks.
3. **path_provider** — Verified publisher flutter.dev, last release **[CHECK]**, Android/iOS/macOS/Linux/Windows (no web), **[CHECK]**/160 points, issues **[CHECK]**, only platform-interface dependencies, BSD-3-Clause: gives the real Documents and Temporary paths so I never hard-code one.
4. **image_picker** — Verified publisher flutter.dev, last release **[CHECK]**, Android/iOS plus web/desktop via file selectors, **[CHECK]**/160 points, issues **[CHECK]**, platform-interface dependencies, BSD-3-Clause: returns `null` on Cancel, so the `null` check is mandatory.
5. **permission_handler** — Publisher **[CHECK: Baseflow, verified?]**, last release **[CHECK]**, Android/iOS (+ Windows/web partially), **[CHECK]**/160 points, issues **[CHECK]** vs. commits **[CHECK]**, depends on its platform-interface and per-platform packages, MIT: needs the manifest entry, the plist key AND the iOS Podfile macro or `request()` silently does nothing on iOS.
6. **url_launcher** — Verified publisher flutter.dev, last release **[CHECK]**, all six platforms, **[CHECK]**/160 points, issues **[CHECK]**, platform-interface dependencies, BSD-3-Clause: `launchUrl` returns `false` when no app can handle the link, and Android 11+ needs `<queries>`.

### Carets and pubspec.lock
- `flutter pub add ...` writes `^x.y.z` for each package (version resolved today: **[CHECK from pubspec.yaml]**).
- `http: ^1.2.0` **accepts** every version `>=1.2.0 <2.0.0` (1.2.0, 1.2.2, 1.5.0…) and **refuses** 1.1.x or older (below the floor) and 2.0.0+ (a new major version may break the API).
- Exact `http` version resolved: **[CHECK in pubspec.lock]**.
- `pubspec.lock` is committed for an **app** so every teammate, CI run and release build resolves exactly the same versions (reproducible builds); libraries do not commit it because their users resolve their own.
- Experiment: with `http: 1.2.0` (no caret) the lock pins exactly 1.2.0 and `flutter pub outdated` shows newer versions as unavailable. Caret put back afterwards.
- `flutter pub outdated`: one package that could be newer is **[CHECK name]**; not upgraded because **[CHECK: e.g. newer major version needs a newer SDK / would change the API and needs its own migration]**.

## Level 3 — Where a token would have gone, and who can read it
`prefs.setString('token', ...)` writes into a **plain file in the app folder** — an XML file in `shared_preferences/` (or a DataStore file) on Android, a `.plist` (NSUserDefaults) on iOS. Nothing is encrypted. It can be read from:
- **a backup** (adb backup / an unencrypted iTunes or Finder backup copies app data off the phone),
- **root / jailbreak** (any process may read app folders),
- **a cable** (a debug build with `adb run-as`, or a device file explorer).

`flutter_secure_storage` puts the value in the iOS Keychain / Android Keystore-encrypted storage, outside readable app files.

Two platform surprises:
- **iOS:** Keychain items can **survive an uninstall** — after delete + reinstall the app may still find the old token and look "signed in" on a fresh install.
- **Android:** when the **lock screen is removed or changed**, Keystore keys can be invalidated, and the saved data can become **unreadable** — `SecureStore.readToken()` catches that, clears the dead entry and the user simply signs in again.

## Level 5 — Permission sequences
**Android emulator (Android 11+):** Take photo → *Don't allow* (`denied`) → tap again → *Don't allow* (`denied`; the system now treats it as "don't ask again") → third tap: **no system dialog**, `request()` returns `permanentlyDenied` immediately → my own AlertDialog → "Open settings" → `openAppSettings()` lands on the app's permission page.

**iOS:** the system dialog appears **once**. After the first *Don't Allow* the status is already `permanentlyDenied` — **one No** — and later `request()` calls show nothing. The Photos library has an extra state that the camera does not: **`limited`** (the user shared only selected photos) — the fourth state after not determined / denied / authorized. Also `restricted` (parental controls): the user cannot change it, so I treat it like permanentlyDenied.

`launchUrl(Uri.parse('kbtu.edu.kz'))` without a scheme returns `false` and nothing opens; with `https://` the browser opens.

## One sentence for the defence
Three places to keep things: `shared_preferences` for settings, secure storage for anything that lets someone be you, a file in Documents for data — and Temporary is temporary. Handle the No: the feature keeps working without the photo.

# Practice 13 — NOTES

## Why the old model could not be tested
When `UsersModel` builds its own repository, the first line I cannot write is the arrange step: there is no way to hand it a repository that fails.

## Widget instead of a `_buildX()` method
A widget can be `const` and has its own rebuild scope.
It also shows by name in DevTools and can be pumped alone in a test.

## Planted `lat` bug
Plan: set `"lat": -37.3159` (a number) in the JSON, run, and paste the real trace here.

```
(paste the full trace from your machine)
```

- Message:
- My first frame (`Geo.fromJson`, file:line:column):
- Path down to `UsersModel.load` and `<asynchronous suspension>`:
- Field and user:

`#0` is the right place to throw, because the bad value is first read there, and the wrong place to fix, because the repository owns the contract with the server: it maps the throw to `BadResponseException`.

## Differences from the handout
- The users screen has no filter row (the city filter lives in Settings), so I extracted the app bar, body, banner, empty view, error view and tile.
- `api_exception.dart` holds the whole hierarchy: Dart requires subclasses of a sealed class to be in the same library.
- `tool/check_layers.sh` skips `main.dart`, which creates the `http.Client`.
- `FakeUserRepository` lives in `lib/` for demo mode and is re-exported from `test/fakes/`.

# Practice 14 — NOTES

## Version `1.0.1+2`
`1.0.1` is the version name that people read. `2` is the build number the store reads; it must go up on every upload.

## Signing key
- Backup location (never the password): (fill in)
- If the key and applicationId were committed, a classmate could sign an APK that Android accepts as an update to my app. With Play App Signing, Google holds the app signing key and a leaked upload key can be reset.
- Scrubbing history: `git filter-repo --invert-paths --path android/key.properties --path upload-keystore.jks`, then `git push --force --all`. A leaked key must still be replaced.
- `keytool -printcert` output: (paste)

## Developer host switch
`fromEnvironment` is fixed when the app is compiled, so it cannot change at run time. The switch must not appear in release, because a user could point the app, and its token, at another server.

## Release (fill in after building)
- Release arm64 APK size / debug APK size:
- A crash log from an obfuscated build shows addresses instead of file names. To restore them:
  `flutter symbolize -i crash.txt -d releases/1.0.1+2/symbols/app.android-arm64.symbols`
