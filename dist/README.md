# dist/

Standalone **CopyWise** release APKs go in this folder.

## Build Standalone APK

Run from a machine with Flutter SDK and Android SDK installed:

```powershell
cd ..\Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\dist\copywise-1.0.0.apk
```

## Release Configuration Highlights

- **Package ID:** `com.example.copywise`
- **Adaptive Icon:** `Source-Code/android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml`
- **Splash Screen:** `Source-Code/android/app/src/main/res/drawable/launch_background.xml`
- **Minimal Permissions:** Removes `android.permission.INTERNET`, disables cleartext traffic, and disables Android cloud auto-backup (`allowBackup="false"`).
- **Release Shrinking:** `isMinifyEnabled = true`, `isShrinkResources = true`, with `proguard-rules.pro`.

> Note: The compiled `.apk` binary is not committed to Git by default to avoid large binary bloat.
