# Source-Code/

The **CopyWise** Flutter application lives here, organized with a clean `lib/src/` structure. All `flutter` commands run from this folder.

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
flutter run                  # Android device / emulator
flutter analyze
flutter test
flutter build apk --release
```

## Structure

```text
lib/
├── main.dart
└── src/
    ├── app.dart
    ├── models/
    ├── providers/
    ├── screens/
    ├── services/
    ├── theme/
    ├── utils/
    └── widgets/
```
