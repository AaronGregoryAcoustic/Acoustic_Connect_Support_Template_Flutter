# Developer Guide

## Quick Start

This Flutter template is designed to make it easy for you to add your reproduction code. You only need to edit **one file**: `lib/main.dart`.

## Where to Add Your Code

Open `lib/main.dart` and look for these comment markers:

```dart
// ==========================================
// ADD YOUR CUSTOM REPRODUCTION CODE BELOW
// ==========================================

// Your code here

// ==========================================
// ADD YOUR CUSTOM REPRODUCTION CODE ABOVE
// ==========================================
```

Add your widgets, buttons, or any other Flutter code between these markers.

## File Structure

```
lib/
├── main.dart              # ← EDIT THIS FILE
└── widgets/               # ← Don't edit these (boilerplate)
    ├── app_wrapper.dart   # Main layout wrapper
    ├── app_header.dart    # Header with app info
    └── app_footer.dart    # Footer with debug info
```

**You should only edit `lib/main.dart`** - all the boilerplate code is hidden in the `widgets/` folder.

## Adding Widgets

The custom content area is a `Column` widget, so you can add any widgets as children:

### Example 1: Simple Button

```dart
// ==========================================
// ADD YOUR CUSTOM REPRODUCTION CODE BELOW
// ==========================================

ElevatedButton(
  onPressed: () {
    print('Button pressed!');
  },
  child: const Text('Test Button'),
),

// ==========================================
// ADD YOUR CUSTOM REPRODUCTION CODE ABOVE
// ==========================================
```

### Example 2: Text Input

```dart
// ==========================================
// ADD YOUR CUSTOM REPRODUCTION CODE BELOW
// ==========================================

const TextField(
  decoration: InputDecoration(
    labelText: 'Enter text',
    border: OutlineInputBorder(),
  ),
),
const SizedBox(height: 16),

// ==========================================
// ADD YOUR CUSTOM REPRODUCTION CODE ABOVE
// ==========================================
```

### Example 3: Using State

If you need state management, convert `MyHomePage` to a `StatefulWidget`:

```dart
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return AppWrapper(
      child: Column(
        children: [
          // ==========================================
          // ADD YOUR CUSTOM REPRODUCTION CODE BELOW
          // ==========================================
          
          Text(
            'Count: $_counter',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _counter++;
              });
            },
            child: const Text('Increment'),
          ),
          
          // ==========================================
          // ADD YOUR CUSTOM REPRODUCTION CODE ABOVE
          // ==========================================
        ],
      ),
    );
  }
}
```

## Available Theme Styles

The app uses Material 3 theming. Access theme colors and text styles:

```dart
// Get theme
final theme = Theme.of(context);
final colorScheme = theme.colorScheme;
final textTheme = theme.textTheme;

// Use theme colors
Container(
  color: colorScheme.primary,
  child: Text(
    'Themed text',
    style: textTheme.headlineMedium,
  ),
)
```

### Common Text Styles

```dart
textTheme.displayLarge       // Very large text
textTheme.headlineLarge      // Large headline
textTheme.headlineMedium     // Medium headline
textTheme.titleLarge         // Large title
textTheme.bodyLarge          // Large body text
textTheme.bodyMedium         // Medium body text (default)
textTheme.bodySmall          // Small body text
textTheme.labelLarge         // Large label (buttons)
```

### Common Colors

```dart
colorScheme.primary          // Primary brand color
colorScheme.secondary        // Secondary brand color
colorScheme.surface          // Surface background
colorScheme.error            // Error state color
colorScheme.onPrimary        // Text on primary color
colorScheme.onSurface        // Text on surface
```

## FVM Commands

### Switch Flutter versions:
```bash
fvm use 3.27.4
fvm use 3.32.2
fvm use 3.35.7
```

### Run Flutter commands with FVM:
```bash
fvm flutter pub get
fvm flutter run
fvm flutter clean
fvm flutter doctor
```

### Without FVM prefix (after terminal restart):
After running `fvm use <version>`, restart your terminal and you can use:
```bash
flutter pub get
flutter run
```

## Debugging

### Hot Reload
Press `r` in the terminal while the app is running to hot reload changes.

### Hot Restart
Press `R` in the terminal to fully restart the app.

### DevTools
```bash
fvm flutter pub global activate devtools
fvm flutter pub global run devtools
```

### Debug Print
```dart
print('Debug message');
debugPrint('Debug message with extra info');
```

## Common Patterns

### Adding Images

1. Create `assets/images/` folder
2. Add image files
3. Update `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/images/
```
4. Use in code:
```dart
Image.asset('assets/images/logo.png')
```

### Adding Packages

1. Add to `pubspec.yaml`:
```yaml
dependencies:
  http: ^1.1.0
```
2. Get packages:
```bash
fvm flutter pub get
```
3. Import:
```dart
import 'package:http/http.dart' as http;
```

## Platform-Specific Code

```dart
import 'dart:io' show Platform;

if (Platform.isIOS) {
  // iOS-specific code
} else if (Platform.isAndroid) {
  // Android-specific code
}
```

## Best Practices

1. **Keep it Simple**: Only add the code needed to reproduce your issue
2. **Use Comments**: Explain what you're trying to reproduce
3. **Test First**: Make sure your code works before submitting
4. **Include Steps**: Document the steps to reproduce in your ticket
5. **Minimal Code**: Remove any code not related to the issue

## Getting Help

- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Widget Catalog](https://docs.flutter.dev/ui/widgets)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design 3](https://m3.material.io/)
