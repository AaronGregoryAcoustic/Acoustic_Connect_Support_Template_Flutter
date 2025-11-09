# Build.gradle.kts Compatibility Issue

## Issue Description

**Problem**: The Connect Flutter CLI tool (`connect_cli`) fails when running on Flutter projects that use Kotlin DSL build files (`build.gradle.kts`).

**Error Message**:
```
PathNotFoundException: Cannot open file, path = '/path/to/project/android/app/build.gradle' 
(OS Error: No such file or directory, errno = 2)
```

**Root Cause**: 
- Modern Flutter projects (created with Flutter 3.16+) use Kotlin DSL by default, generating `build.gradle.kts` files
- The Connect CLI tool is hardcoded to look for Groovy-based `build.gradle` files
- The tool fails at the `updateBuildGradle` step in `setup_mobile_platforms.dart`

## Affected Components

**File**: `package:connect_cli/setup_mobile_platforms.dart` (line 58)

**Code**:
```dart
File buildGradleFile = File('${currentProjectDir.path}/android/app/build.gradle');
String buildGradleContent = buildGradleFile.readAsStringSync();
```

The tool expects:
- `/android/app/build.gradle` (Groovy)

But Flutter 3.16+ creates:
- `/android/app/build.gradle.kts` (Kotlin DSL)

## Current Workaround

Create a copy of `build.gradle.kts` with the `.gradle` extension:

```bash
cd <project_root>/android/app
cp build.gradle.kts build.gradle
```

**After this workaround**, the Connect CLI runs successfully and modifies the copied `build.gradle` file.

## Limitations of Workaround

1. **Dual maintenance**: Both `build.gradle` and `build.gradle.kts` files exist
2. **Confusion**: Developers may not know which file to edit
3. **Build system**: Android Gradle only uses `build.gradle.kts` (the `.kts` version takes precedence)
4. **Manual sync**: Changes made by Connect CLI to `build.gradle` must be manually copied to `build.gradle.kts`

## Recommended Fix (For Acoustic Engineering Team)

Update `connect_cli` to support both file formats:

```dart
// Proposed fix for setup_mobile_platforms.dart
File buildGradleFile;

// Try Kotlin DSL first (modern Flutter)
File kotlinFile = File('${currentProjectDir.path}/android/app/build.gradle.kts');
if (kotlinFile.existsSync()) {
  buildGradleFile = kotlinFile;
} else {
  // Fallback to Groovy (legacy Flutter)
  buildGradleFile = File('${currentProjectDir.path}/android/app/build.gradle');
}

if (!buildGradleFile.existsSync()) {
  throw Exception('No build.gradle or build.gradle.kts file found');
}

String buildGradleContent = buildGradleFile.readAsStringSync();
```

## Impact

**Severity**: High
- Affects all new Flutter projects (Flutter 3.16+)
- Blocks SDK integration without manual workaround
- Poor developer experience

**Affected Versions**:
- `connect_flutter_plugin`: 2.36.5-beta (confirmed)
- Likely affects: All versions of connect_cli

**Flutter Versions Affected**:
- Flutter 3.16.0 and later (introduced Kotlin DSL as default)
- Confirmed on: Flutter 3.27.4, 3.32.2, 3.35.7

## Steps to Reproduce

1. Create new Flutter project with Flutter 3.16+:
   ```bash
   flutter create test_app
   ```

2. Add `connect_flutter_plugin` to `pubspec.yaml`

3. Run `flutter pub get`

4. Copy connect_cli to home directory

5. Run connect_cli:
   ```bash
   dart run $HOME/connect_cli/bin/connect_cli.dart
   ```

6. **Result**: Error occurs at "Setup mobile platforms" step

## JIRA Details

**Title**: Connect CLI fails on Flutter 3.16+ projects using build.gradle.kts

**Component**: connect_cli / connect_flutter_plugin

**Priority**: High

**Affects Versions**: 2.36.5-beta (and likely all previous versions)

**Environment**:
- Flutter: 3.27.4, 3.32.2, 3.35.7 (tested)
- Dart: 3.6.2, 3.8.1, 3.9.2
- Platform: macOS (issue is platform-independent)

**Steps to Reproduce**: See above

**Expected Behavior**: CLI should work with both Groovy and Kotlin DSL build files

**Actual Behavior**: CLI crashes with PathNotFoundException

**Workaround**: Copy `build.gradle.kts` to `build.gradle` before running CLI

## Additional Notes

- This is a breaking change from Flutter's side (migration from Groovy to Kotlin DSL)
- Flutter's migration guide: https://docs.flutter.dev/release/breaking-changes/flutter-gradle-plugin-apply
- The Kotlin DSL has been the default since Flutter 3.16.0 (released Nov 15, 2023)
- Acoustic SDK should prioritize fixing this as it affects all modern Flutter developers

## Files Modified in Workaround

**Created**: `/android/app/build.gradle` (copy of build.gradle.kts)

**Original (untouched)**: `/android/app/build.gradle.kts` (actual build file used by Android)

## Documentation Updates Needed

1. Update integration guide to mention the workaround
2. Add troubleshooting section for this error
3. Document which file to edit after CLI runs (answer: build.gradle.kts)
4. Update CLI tool to support Kotlin DSL

---

**Reported by**: Support Team  
**Date**: November 9, 2025  
**Template Version**: Acoustic Connect Support Template Flutter v1.0
