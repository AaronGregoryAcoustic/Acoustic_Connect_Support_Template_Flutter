# Acoustic Connect Support Template - Flutter

A minimal Flutter template for reproducing issues with Acoustic Connect SDK. This template is designed for customers to clone and add their reproduction code.

## Prerequisites

- **Flutter**: 3.27.4 or higher (tested with 3.27.4, 3.32.2, and 3.35.7)
- **FVM (Flutter Version Management)**: Recommended for version management
- **IDE**: VS Code, Android Studio, or IntelliJ IDEA

## Installation

### 1. Install FVM (if not already installed)

**macOS/Linux:**
```bash
brew tap leoafarias/fvm
brew install fvm
```

**Windows:**
```bash
choco install fvm
```

Or install via pub:
```bash
dart pub global activate fvm
```

### 2. Clone the repository

```bash
git clone <repository-url>
cd Acoustic_Connect_Support_Template_Flutter
```

### 3. Install Flutter version

This project uses Flutter 3.32.2 (customer version), but is compatible with 3.27.4+:

```bash
fvm install
```

This will install the Flutter version specified in `.fvmrc`.

### 4. Get dependencies

```bash
fvm flutter pub get
```

### 5. Run the app

```bash
fvm flutter run
```

Or target a specific platform:

**iOS:**
```bash
fvm flutter run -d ios
```

**Android:**
```bash
fvm flutter run -d android
```

List available devices:
```bash
fvm flutter devices
```

> ℹ️ **Note**: On first run, the app will use default Acoustic test credentials and post data to Acoustic's test organization. Continue to the next section to configure it with your own credentials.

## Configure the SDK

To configure the SDK to use your own Acoustic Connect credentials:

### 1. Set up Connect CLI

In order to correctly configure the SDK to use the settings in the localized **ConnectConfig.json** file, you must set up the Connect CLI tool.

1. Copy the Connect Automation CLI directory from your pub-cache to your home directory:

```bash
cp -r ~/.pub-cache/hosted/pub.dev/connect_flutter_plugin-*/package/connect_cli ~/connect_cli
```

2. Navigate to the `connect_cli` directory and fetch dependencies:

```bash
cd ~/connect_cli
flutter pub get
cd -
```

### 2. Update ConnectConfig.json

1. In the root project directory, open **ConnectConfig.json** and update the `AppKey` and `PostMessageUrl` parameters with your credentials.

2. Run the Connect Command Line Tool:

```bash
dart run ~/connect_cli/bin/connect_cli.dart
```

3. Clean and rebuild your application:

```bash
fvm flutter clean
fvm flutter pub get
fvm flutter run
```

4. **Important**: Close the app and run again:

```bash
fvm flutter run
```

> ⚠️ **Note**: After updating **ConnectConfig.json**, you must run the Connect CLI tool and rebuild the app **twice** for iOS to pick up the configuration changes. This is due to a timing issue where the first build may use cached configuration.

**iOS:**
```bash
fvm flutter run -d ios
```

**Android:**
```bash
fvm flutter run -d android
```

List available devices:
```bash
fvm flutter devices
```

## Project Structure

```
lib/
├── main.dart              # Main entry point (edit this file)
└── widgets/
    ├── app_wrapper.dart   # Main layout wrapper
    ├── app_header.dart    # Header with app info
    └── app_footer.dart    # Footer with debug info
```

## Adding Your Reproduction Code

Edit `lib/main.dart` and add your code between the comment markers:

```dart
// ==========================================
// ADD YOUR CUSTOM REPRODUCTION CODE BELOW
// ==========================================

// Your code here

// ==========================================
// ADD YOUR CUSTOM REPRODUCTION CODE ABOVE
// ==========================================
```

## Testing with Different Flutter Versions

This template supports Flutter 3.27.4+. To test with different versions:

### Switch to a specific version:
```bash
fvm use 3.27.4
fvm flutter pub get
```

### Verify compatibility:
```bash
fvm flutter doctor
```

### Supported versions:
- **3.27.4** (Dart 3.6.2) - Minimum supported
- **3.32.2** (Dart 3.8.1) - Customer version (default)
- **3.35.7** (Dart 3.9.2) - Latest stable

## Troubleshooting

### Known Issues

#### Android: TealeafLayoutConfig.json Warnings (Plugin Bug)
When running on Android, you may see NullPointerException errors in the logs mentioning `TealeafLayoutConfig.json`:
```
Tealeaf Library Error: Error in AutoLayout reading AutoLayout from TealeafLayoutConfig.json
```

**This is a harmless bug in connect_flutter_plugin 2.36.5-beta.** The plugin internally tries to read the legacy Tealeaf config file instead of the newer ConnectLayoutConfig.json file. These errors:
- Do NOT prevent the SDK from working
- Do NOT affect app functionality  
- Will be fixed in a future plugin version
- Can be safely ignored

The SDK still initializes correctly and uses the proper **ConnectLayoutConfig.json** and **ConnectAdvancedConfig.json** files.

### Clean build artifacts:
```bash
fvm flutter clean
fvm flutter pub get
```

### Reset to fresh state:
```bash
# Remove build artifacts
rm -rf build/
rm -rf .dart_tool/

# iOS specific
rm -rf ios/Pods/
rm -rf ios/.symlinks/
rm -rf ios/Flutter/Flutter.framework
rm -rf ios/Flutter/Flutter.podspec

# Android specific
rm -rf android/.gradle/
rm -rf android/.idea/
rm -rf android/build/

# Get dependencies again
fvm flutter pub get

# iOS: Re-install pods
cd ios && pod install && cd ..
```

### Terminal shows wrong Flutter version:
If you're using VS Code, restart the terminal after running `fvm use <version>`.

### FVM command not found:
Make sure FVM is in your PATH:
```bash
# For pub installation
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

## App Display Name

The app displays as "Support Sample App" on devices.

## Finding Latest SDK Versions

### Flutter Plugin (pub.dev)
- **Latest Plugin Version**: https://pub.dev/packages/connect_flutter_plugin
- Check for updates and changelog on pub.dev

### Android SDK Versions

#### Beta Releases
- **GitHub Commits**: https://github.com/go-acoustic/Android_Maven/commits/master/
- Each commit shows the beta version number and release notes
- Look for commits with titles like "Beta Connect build: 10.4.67-beta"

#### All Releases (Stable & Beta)
- **Maven Repository**: https://s01.oss.sonatype.org/content/repositories/releases/io/github/go-acoustic/
- Browse directories for:
  - `connect/` - Android Connect SDK versions
  - `tealeaf/` - Android Tealeaf SDK versions  
  - `eocore/` - Android EOCore SDK versions

### iOS SDK Versions
- iOS SDK versions are specified in the Flutter plugin's `ios/connect_flutter_plugin.podspec`
- Check the plugin's podspec file for the exact native SDK versions being used

## Checking Installed SDK Versions

The `iOSVersion` and `AndroidVersion` fields in `ConnectConfig.json` are metadata only and do not control which SDK versions are actually installed. To check the actual installed versions:

### Android SDK Version

**Check which version is actually being used by the app:**
```bash
cd android && ./gradlew app:dependencies --configuration debugRuntimeClasspath | grep "io.github.go-acoustic:connect:"
```

Example output:
```
|    +--- io.github.go-acoustic:connect:10.4.67-beta
```

**Note:** The `find ~/.gradle/caches/` command shows all cached versions ever downloaded, but `gradlew dependencies` shows which version is **actually being used** in your app.

The actual version is determined by the plugin's `android/build.gradle` dependency (`io.github.go-acoustic:connect:+` pulls the latest from the staging repository).

#### Forcing a Specific Android SDK Version

By default, the Flutter plugin uses `io.github.go-acoustic:connect:+` which downloads the latest available version from the staging repository. To force a specific version:

1. Open `android/app/build.gradle`
2. Find the commented-out section near the bottom:
```gradle
// Uncomment to force specific Android SDK version
// dependencies {
//     implementation('io.github.go-acoustic:connect:10.4.67-beta')
// }
// configurations.all {
//     resolutionStrategy {
//         force 'io.github.go-acoustic:connect:10.4.67-beta'
//     }
// }
```
3. Uncomment the code and change the version number to your desired version
4. Run `cd android && ./gradlew clean` to clear cached dependencies
5. Rebuild the app

This is useful for testing with a specific SDK version or using a newer beta version than what the plugin's `connect:+` resolves to.

### iOS SDK Versions

**Check Podfile.lock for installed pod versions:**
```bash
cd ios && grep -E "(AcousticConnectDebug|TealeafDebug|EOCoreDebug) \(" Podfile.lock
```

Example output:
```
AcousticConnectDebug (1.0.70)
TealeafDebug (10.6.327)
EOCoreDebug (2.3.325)
```

The iOS versions are determined by the Flutter plugin's `podspec` file dependencies.

## Documentation

- [Flutter Documentation](https://docs.flutter.dev/)
- [FVM Documentation](https://fvm.app/)
- [Acoustic SDK Documentation](https://developer.goacoustic.com/acoustic-connect/docs/integrate-the-connect-library-into-a-flutter-app#required-configuration)

## Support

For issues related to Acoustic Connect SDK, please contact Acoustic Support with:
1. This reproduction app
2. Steps to reproduce
3. Expected vs actual behavior
4. Flutter and Dart versions used

