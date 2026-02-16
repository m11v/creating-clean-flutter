---
name: creating-clean-flutter
description: Creates a minimal, production-ready Flutter project with strict linting rules, clean architecture, and GitHub CI workflow. Use when the user asks to create, build, generate, scaffold, initialize, or set up a new Flutter project or Flutter app.
argument-hint: <project_name> [--org com.example] [--platforms android,ios] [--overwrite]
allowed-tools: Bash(python3 *), Bash(flutter *)
---

# Creating Clean Flutter Projects

Creates minimal, production-ready Flutter projects with clean code and no boilerplate.

## What it does

This skill creates Flutter projects that are:
1. **🎯 Minimal** - Simple App class with empty Scaffold (no MyHomePage counter example)
2. **🚫 Comment-free** - All Dart and YAML files without tutorial comments
3. **📏 Strictly linted** - Includes `prefer_single_quotes: true` and `avoid_print: true`
4. **🧪 Test-ready** - placeholder_test.dart that always passes (for CI/CD)
5. **🔄 CI/CD enabled** - GitHub Actions workflow (main.yml) pre-configured
6. **✅ Validated** - Automatically runs format, analyze, and test

## Usage

### In Claude Code

Simply ask Claude:
```
Create a Flutter app called my_app
Generate a new Flutter project with org com.example
Build a Flutter application for Android and iOS
```

### Manual invocation

```
/creating-clean-flutter my_app
```

### Command line

```bash
python3 ~/.claude/skills/creating-clean-flutter/clean_flutter.py my_app --org com.example --platforms android,ios
```

## Parameters

| Parameter | Required | Description | Default |
|-----------|----------|-------------|---------|
| `name` | ✅ Yes | Project name (use snake_case) | - |
| `--org` | No | Organization identifier (e.g., com.example) | `com.example` |
| `--platforms` | No | Comma-separated platforms | All platforms |
| `--overwrite` | No | Overwrite existing directory | `false` |

## Generated Structure

```
my_app/
├── .github/
│   └── workflows/
│       └── main.yml             # CI workflow (name: "My App")
├── lib/
│   ├── main.dart                # Clean entry point
│   └── app.dart                 # Simple App + empty Scaffold
├── test/
│   └── placeholder_test.dart    # Basic test (1+1=2)
├── analysis_options.yaml        # Linting rules (no comments)
├── pubspec.yaml                 # Clean, no comments
└── README.md
```

## Generated Code

### lib/main.dart (no comments)
```dart
import 'package:flutter/material.dart';

import 'app.dart';

void main() {
  runApp(const App());
}
```

### lib/app.dart (simple & clean)
```dart
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(),
    );
  }
}
```

**Features**:
- No MyHomePage or counter example
- No comments
- `debugShowCheckedModeBanner: false` - hides debug banner
- Empty Scaffold - ready for your UI

### test/placeholder_test.dart
```dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('placeholder: 1 + 1 = 2', () {
    expect(1 + 1, 2);
  });
}
```

**Why placeholder_test.dart?**
- The default `widget_test.dart` expects MyHomePage, which we don't include
- This simple test always passes, ensuring CI/CD works from day one
- Delete it when you add real tests

### pubspec.yaml (clean, no comments)
```yaml
name: my_app
description: "A new Flutter project."
publish_to: 'none'

version: 1.0.0+1

environment:
  sdk: ^3.10.4

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

### analysis_options.yaml (no comments)
```yaml
include: package:flutter_lints/flutter.yaml

linter:
  rules:
    prefer_single_quotes: true
    avoid_print: true
```

### .github/workflows/main.yml
```yaml
name: My App

on:
  push:
    branches: [ main ]
  pull_request:

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          channel: stable
          cache: true
      - name: Get dependencies
        run: flutter pub get
      - name: Format check
        run: dart format --set-exit-if-changed .
      - name: Analyze
        run: flutter analyze
      - name: Test
        run: flutter test
```

**Note**: The workflow name is automatically set to your project name in Title Case.

## Workflow Steps

The script automatically performs these steps:

1. **📦 Create project** - Runs `flutter create` with latest template
2. **📝 Add flutter_lints** - Adds linter to `pubspec.yaml`
3. **📦 Get dependencies** - Runs `flutter pub get`
4. **✂️ Create clean structure** - Generates simple app.dart and main.dart
5. **🧹 Clean pubspec.yaml** - Removes all comments and extra blank lines
6. **📏 Clean analysis_options** - Removes comments, adds linter rules
7. **🧪 Setup tests** - Removes widget_test.dart, adds placeholder_test.dart
8. **🔄 Create CI workflow** - Adds main.yml with project-specific name
9. **💅 Format code** - Runs `dart format .`
10. **🔍 Analyze** - Runs `flutter analyze`
11. **🧪 Test** - Runs `flutter test`

## Requirements

- Flutter SDK installed and on PATH
- Python 3.6+

Check Flutter installation:
```bash
flutter --version
```

## Examples

### Simple mobile app
```bash
python3 ~/.claude/skills/creating-clean-flutter/clean_flutter.py my_mobile_app --platforms android,ios
```

### With custom organization
```bash
python3 ~/.claude/skills/creating-clean-flutter/clean_flutter.py my_app --org com.mycompany --platforms android,ios
```

### Overwrite existing
```bash
python3 ~/.claude/skills/creating-clean-flutter/clean_flutter.py my_app --overwrite
```

## Troubleshooting

### "flutter: command not found"
Install Flutter SDK and add to PATH: https://flutter.dev/docs/get-started/install

### "Target directory already exists"
Use `--overwrite`:
```bash
python3 ~/.claude/skills/creating-clean-flutter/clean_flutter.py my_app --overwrite
```

### Tests fail after creation
This shouldn't happen - the skill runs all tests before completing. If you see this:
1. Check Flutter installation: `flutter doctor`
2. Try manually: `cd my_app && flutter test`
3. Report as an issue

## Design Philosophy

This skill prioritizes **clean, minimal code** over tutorial examples:

| Aspect | Flutter Default | This Skill |
|--------|-----------------|------------|
| app.dart | Complex counter app with MyHomePage, _MyHomePageState | Simple App with empty Scaffold |
| Comments | Verbose tutorial comments everywhere | None - let code speak |
| Debug banner | Visible DEBUG banner | Hidden with `debugShowCheckedModeBanner: false` |
| Tests | widget_test.dart (breaks without MyHomePage) | placeholder_test.dart (always passes) |
| YAML files | Many comments explaining options | Clean, only essential content |
| CI/CD | Not included | GitHub Actions pre-configured |
| Workflow name | N/A | Uses your project name |

**Result**: A truly blank slate, not a tutorial app you need to clean up.

## After Creation

Once your project is created:

1. **Open in IDE**:
   ```bash
   cd my_app
   code .  # VS Code
   ```

2. **Start building**:
   - Replace the empty `Scaffold()` in app.dart with your UI
   - Add your first widget
   - Delete placeholder_test.dart when you add real tests

3. **Run the app**:
   ```bash
   flutter run
   ```

4. **Push to GitHub**:
   - Create a repo on GitHub
   - Push your code
   - GitHub Actions will automatically run CI

## Tips

- Use **snake_case** for project names (my_app, not MyApp)
- The empty Scaffold is intentional - it's your blank canvas
- Keep the linter rules - they enforce good Flutter practices
- The CI workflow is ready to use - just push to GitHub
- Delete placeholder_test.dart once you add real tests

## Related

- [Flutter Documentation](https://flutter.dev/docs)
- [flutter_lints Package](https://pub.dev/packages/flutter_lints)
- [GitHub Actions for Flutter](https://docs.github.com/en/actions)
