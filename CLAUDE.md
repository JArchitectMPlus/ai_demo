# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

### Development
- **Run the app**: `flutter run`
- **Run on specific device**: `flutter run -d [device_id]` (use `flutter devices` to list available devices)
- **Hot reload**: Press `r` in the terminal while app is running
- **Hot restart**: Press `R` in the terminal while app is running

### Build
- **Build Android APK**: `flutter build apk`
- **Build Android App Bundle**: `flutter build appbundle`
- **Build iOS**: `flutter build ios` (requires macOS with Xcode)
- **Build for web**: `flutter build web`

### Testing & Analysis
- **Run tests**: `flutter test`
- **Run a specific test file**: `flutter test test/[test_file].dart`
- **Analyze code**: `flutter analyze`
- **Check formatting**: `dart format --set-exit-if-changed .`
- **Fix formatting**: `dart format .`

### Dependencies
- **Install dependencies**: `flutter pub get`
- **Upgrade dependencies**: `flutter pub upgrade`
- **Check outdated packages**: `flutter pub outdated`

## Architecture

This is a Flutter application with the following key dependencies:
- **cached_network_image** (^3.3.1): For handling network images with caching
- **flutter_screenutil** (^5.9.3): For responsive design across different screen sizes
- **font_awesome_flutter** (^10.7.0): Extended icon set beyond Material Icons

The project uses Flutter SDK version ^3.8.1 and follows standard Flutter project structure with platform-specific directories (android/, ios/, macos/, linux/, windows/, web/) for multi-platform support.

Currently, the app has a minimal structure with a single main.dart file containing MyApp and MyHomePage widgets. The analysis_options.yaml includes the flutter_lints package for code quality enforcement.

## Development Rules

The `rules/` directory contains evaluation criteria and testing guidelines for building this demo web application. When developing features, refer to these rules for:
- Web-specific performance and optimization guidelines
- Responsive design validation requirements
- Component testing strategies
- Accessibility standards
- Build and deployment verification procedures
- User interaction testing patterns

These rules help ensure consistent quality and proper evaluation of features being developed for the demo application.