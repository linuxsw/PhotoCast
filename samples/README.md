# SkyLens Flutter Template
Updated: 2025-11-16

This folder contains a minimal Flutter starter focusing on:
- i18n (English/Korean via easy_localization)
- Material 3 theming
- Routing (go_router)
- Sample screens: Add Trip / Add Trail
- Stubs for offline-first (Hive/SQLite) and FCM

## Quick Start
```bash
flutter create skylens_flutter
cd skylens_flutter
# Overwrite with these files/folders:
# - lib/
# - assets/translations/
# - pubspec.yaml
flutter pub get
flutter run
```

## Enable i18n
- Strings in `assets/translations/en.json` and `ko.json`
- Change app language by device locale. You can also set `context.setLocale(const Locale('ko'))`.

## Theming
- Centralized in `ThemeData` using Material 3 + colorSchemeSeed.

## Offline & FCM (Next Steps)
- Add Hive boxes or Drift for local data.
- Configure Firebase per platform:
  - Add `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
  - Initialize Firebase in `main()` if using FCM/background handlers.

## Navigation
- `/` -> AddTripPage
- `/add-trail` -> AddTrailPage
