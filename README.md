# PhotoCast
Mobile app to help photographers plan when/where conditions are best.

## SkyLens Flutter template (samples/)
The `samples` folder contains a minimal Flutter starter focused on:
- i18n (English/Korean via easy_localization)
- Material 3 theming
- Routing with go_router
- Sample screens: Add Trip / Add Trail
- Stubs for offline-first (Hive/SQLite) and FCM

Quick start to try the sample:
```bash
flutter create skylens_flutter
cd skylens_flutter
# Overwrite with files from samples/:
# - lib/
# - assets/translations/
# - pubspec.yaml
flutter pub get
flutter run
```
Navigation: `/` -> AddTripPage, `/add-trail` -> AddTrailPage.  
To enable i18n, keep translations in `assets/translations/en.json` and `ko.json`; you can force Korean with `context.setLocale(const Locale('ko'))`.

## Build & test locally
The repo ships source under `samples/`. Create platform scaffolding and run builds/tests from there so you do not touch global SDKs.

### 0. Prepare the sample workspace
```bash
cd samples
flutter pub get
flutter create . --platforms=android,ios --org com.photocast.app
```
`flutter create .` (with `--platforms`) adds the missing `android/` and `ios/` folders without overwriting `lib/` or `pubspec.yaml`. Run it once per clean checkout.

### Android 16 / Galaxy Z Fold 7
1. **Device/emulator**
   - Physical device: enable Developer Options + USB debugging on your Galaxy Z Fold 7 (Android 16), connect via USB-C, and verify with `adb devices`.
   - Emulator: Android Studio → Device Manager → "Create Device" → choose a foldable profile (e.g., Pixel Fold) → select Android 16 (API 35) system image → finish and launch.
2. **SDK configuration**
   - In `android/app/build.gradle` set `compileSdkVersion 35`, `targetSdkVersion 35`, and keep `minSdkVersion >= 26` for modern features.
   - Confirm `ANDROID_HOME`/`JAVA_HOME` are supplied (direnv `.envrc` handles this).
3. **Build / run commands**
```bash
cd samples
fvm flutter devices              # note Galaxy/emulator ID
fvm flutter run -d <device_id>   # debug build on selected device

# Release artifacts
fvm flutter build apk --release --target-platform android-arm64
fvm flutter build appbundle --release --target-platform android-arm64
```
   - The APK lands in `samples/build/app/outputs/flutter-apk/`; the `.aab` lands in `samples/build/app/outputs/bundle/release/`.
   - Use `adb install -r build/app/outputs/flutter-apk/app-release.apk` to sideload on the Fold if needed.

4. **Testing**
```bash
cd samples
fvm flutter test                     # unit/widget tests (test/ directory)
fvm flutter drive --target=test_driver/app.dart --driver=test_driver/integration_test.dart   # optional integration tests
```

### iOS / iPhone 16 Pro Max
1. **Simulator or device**
   - Simulator: `xcrun simctl create "iPhone 16 Pro Max" "iPhone 16 Pro Max"` (requires Xcode 16 profiles) then `open -a Simulator` and boot it from the Devices list.
   - Physical device: plug in your iPhone 16 Pro Max, trust the Mac, and ensure it appears in `Xcode → Window → Devices and Simulators`.
2. **Runner project**
   - From `samples/`, run `open ios/Runner.xcworkspace` once to let Xcode generate schemes and handle signing.
   - Set the `Runner` target’s deployment target to iOS 18 (or whatever matches iPhone 16) and configure signing team/bundle ID.
3. **Build / run commands**
```bash
cd samples
fvm flutter run -d "iPhone 16 Pro Max"         # debug run in simulator/device
fvm flutter build ios --release                 # builds Xcode archive (requires signing)
fvm flutter build ipa --release --export-options-plist=ios/Runner/ExportOptions.plist   # optional IPA export
```
   - If you do not have signing set up, add `--no-codesign` for local smoke testing, but App Store/TestFlight uploads require proper signing.

4. **Testing**
```bash
cd samples
fvm flutter test
fvm flutter test test/widget_test.dart          # run specific suites
```
   - For UI testing on simulator, combine `fvm flutter drive` with an iOS-specific driver target.

### General tips
- `flutter clean` (or `fvm flutter clean`) before switching channels/SDK versions.
- `fvm flutter pub run build_runner build --delete-conflicting-outputs` if you later add code generation.
- Keep `samples/.fvmrc` (if using FVM per project) to pin SDK versions for teammates.

## macOS Flutter/Dart setup
Prep a Mac for Flutter/Dart with common steps, then pick your editor track (Xcode or VS Code).

### Common setup
1) Install Homebrew (if missing) from https://brew.sh and ensure `brew doctor` is clean.

2) Install core dependencies (Flutter, Android platform tools, CocoaPods):
```bash
brew install --cask flutter android-platform-tools
brew install cocoapods               # formula (not the deprecated cocoapods-app cask)
```

3) Ensure PATH includes Flutter/Dart (Homebrew installs Flutter under /opt/homebrew/Caskroom/flutter):
```bash
cat <<'EOF' >> ~/.zprofile
export PATH="/opt/homebrew/Caskroom/flutter/latest/flutter/bin:$PATH"
EOF
source ~/.zprofile
flutter --version
```
Flutter bundles Dart, so a separate Dart install is usually unnecessary. If you want a standalone SDK: `brew install dart-sdk`.

4) Optional: install FVM via pub (preferred since there’s no Homebrew formula):
```bash
dart pub global activate fvm
cat <<'EOF' >> ~/.zprofile
export PATH="$HOME/.pub-cache/bin:$PATH"
EOF
source ~/.zprofile
fvm install stable
fvm global stable
```

### Optional: automatic PATH loading (direnv)
Use [direnv](https://direnv.net) so that entering this repo automatically exports Flutter/Android/JAVA paths defined in `.envrc`.

```bash
brew install direnv
cat <<'EOF' >> ~/.zprofile
eval "$(direnv hook zsh)"
EOF
source ~/.zprofile
cd /path/to/PhotoCast
direnv allow   # trust the repo’s .envrc once
```
The default `.envrc` sets `FLUTTER_ROOT=/opt/homebrew/Caskroom/flutter/latest/flutter`, `ANDROID_HOME=$HOME/Library/Android/sdk`, and `JAVA_HOME=/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home`, then appends the relevant `bin` directories to `PATH`. Override any values by creating `.envrc.local` (ignored by git) that exports your custom paths before running `direnv allow`.

5) Android tooling (recommended: Android Studio)
- Install Android Studio (includes JDK + SDK Manager):
```bash
brew install --cask android-studio
open -a "Android Studio"   # run once to let it finish setup
```
- In Android Studio, use SDK Manager to install:
  - Android SDK Platform-Tools
  - Android 35 SDK Platform
  - Android SDK Command-line Tools (latest)
  - Android SDK Build-Tools 35.x
- Then set env vars in your shell profile:
```bash
cat <<'EOF' >> ~/.zprofile
export ANDROID_HOME="$HOME/Library/Android/sdk"
export ANDROID_SDK_ROOT="$HOME/Library/Android/sdk"
export PATH="$PATH:$ANDROID_HOME/platform-tools"
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin"
EOF
source ~/.zprofile
```
Install Java (needed by sdkmanager/build tools):
```bash
brew install openjdk
sudo ln -sfn /opt/homebrew/opt/openjdk/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk
cat <<'EOF' >> ~/.zprofile
export JAVA_HOME="/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
export PATH="$JAVA_HOME/bin:$PATH"
EOF
source ~/.zprofile
```

If you’d rather skip Android Studio, manually install command-line tools:
```bash
mkdir -p "$ANDROID_HOME/cmdline-tools"
cd "$ANDROID_HOME/cmdline-tools"
curl -LO "https://dl.google.com/android/repository/commandlinetools-mac-11076708_latest.zip"
unzip -q commandlinetools-mac-11076708_latest.zip
rm commandlinetools-mac-11076708_latest.zip
mv cmdline-tools latest   # align with PATH set above
```

Then install required SDK components (build tools, platform, and licenses):
```bash
yes | sdkmanager --install "cmdline-tools;latest" "platform-tools" "platforms;android-35" "build-tools;35.0.0"
yes | sdkmanager --licenses
```

Tip: Android Studio’s GUI path is easier—if you use it, you can skip the manual command-line tools download and just set the env vars above.

6) Verify and fix any reported issues:
```bash
fvm flutter doctor   # or: flutter doctor
```

### Xcode path (iOS builds + Simulator)
```bash
sudo xcode-select --install
sudo xcodebuild -license
# CocoaPods already installed above; if not:
# sudo gem install cocoapods && pod setup
```
Use Xcode to manage iOS signing profiles and launch the iOS Simulator.

### VS Code path
```bash
brew install --cask visual-studio-code
code --install-extension Dart-Code.dart-code
code --install-extension Dart-Code.flutter
# If using fvm: code --install-extension leoafarias.fvm
```

Project tips:
- Use `fvm flutter` commands if FVM is installed to pin SDK per project.
- Run `flutter pub get` in the project root before building.
- Start iOS Simulator via Xcode or `open -a Simulator`; start Android emulators from Android Studio’s Device Manager.
