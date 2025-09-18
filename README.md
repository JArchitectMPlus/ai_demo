# Flutter AI Demo

A modern Flutter web application demonstrating AI integration capabilities and responsive design patterns.

## Features

- Responsive design with Flutter ScreenUtil
- Network image caching with cached_network_image
- Extended icon support with Font Awesome
- Multi-platform support (Web, iOS, Android, Desktop)

## Getting Started

### Prerequisites

- Flutter SDK ^3.8.1
- Dart SDK
- IDE with Flutter support (VS Code, Android Studio, IntelliJ)

### Installation

1. Clone the repository:
```bash
git clone git@github.com:JArchitectMPlus/ai_demo.git
cd ai_demo
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run
```

For web specifically:
```bash
flutter run -d chrome
```

## Available Commands

### Development
- `flutter run` - Run the app
- `flutter run -d [device_id]` - Run on specific device
- Hot reload: Press `r` while app is running
- Hot restart: Press `R` while app is running

### Build
- `flutter build web` - Build for web
- `flutter build apk` - Build Android APK
- `flutter build appbundle` - Build Android App Bundle
- `flutter build ios` - Build for iOS (macOS only)

### Testing & Quality
- `flutter test` - Run all tests
- `flutter analyze` - Analyze code
- `dart format .` - Format code

## Project Structure

```
ai_demo/
├── lib/
│   └── main.dart           # Main application entry point
├── web/                    # Web-specific assets
├── android/               # Android-specific configuration
├── ios/                   # iOS-specific configuration
├── test/                  # Test files
├── rules/                 # Development and evaluation criteria
└── CLAUDE.md             # AI assistant guidance
```

## Dependencies

- **cached_network_image** (^3.3.1) - Network image caching
- **flutter_screenutil** (^5.9.3) - Responsive design utilities
- **font_awesome_flutter** (^10.7.0) - Extended icon library

## Development

This project includes evaluation rules in the `rules/` directory for:
- Web performance optimization
- Responsive design validation
- Component testing strategies
- Accessibility standards
- Build verification procedures

## License

This project is available for demonstration and educational purposes.

## Contributing

This is a demo project. For any questions or suggestions, please open an issue in the repository.
