# AI Maps Clone - Build Instructions

This project is a Flutter-based clone of the AI Maps app (vn.aimap.android.app) analyzed from the original APK.

## Prerequisites

1. **Flutter SDK** (>=3.19.0)
   ```bash
   flutter --version
   ```

2. **Android Studio** with:
   - Android SDK (API 34)
   - NDK (26.1.10909125)
   - JDK 17+

3. **Firebase Project** (for analytics, auth, remote config)
   - Create at https://console.firebase.google.com
   - Add Android app with package name: `vn.aimap.android.app`
   - Download `google-services.json` to `android/app/`

4. **MapLibre API** (for map tiles)
   - The app uses custom tile server: `https://api.aimaps.vn`
   - You'll need your own tile server or modify the URLs in `lib/core/app_config.dart`

## Project Setup

### 1. Clone and Install Dependencies

```bash
cd D:\Project\ai_maps_clone
flutter pub get
```

### 2. Configure Android

Create `android/local.properties`:
```properties
flutter.sdk=C:\\path\\to\\flutter
flutter.versionCode=16
flutter.versionName=1.0.7
```

Create `android/keystore.properties` (for release builds):
```properties
storeFile=path/to/keystore.jks
storePassword=your_store_password
keyAlias=your_key_alias
keyPassword=your_key_password
```

### 3. Add Firebase Configuration

Place `google-services.json` in `android/app/`

Update `lib/firebase_options.dart` with your actual Firebase credentials.

### 4. Add Map Assets

Copy these assets from the original APK or create your own:

```
assets/
├── anim/
│   ├── ai-loader.json          # Lottie animation for splash
│   ├── finding-routes.lottie   # Route finding animation
│   ├── robot-searching.lottie  # Search animation
│   └── compass-calibrate.json  # Compass calibration
├── fonts/
│   ├── GoogleSansFlex_24pt-Regular.ttf
│   ├── GoogleSansFlex_24pt-Medium.ttf
│   ├── GoogleSansFlex_24pt-SemiBold.ttf
│   ├── GoogleSansFlex_24pt-Bold.ttf
│   └── D-DIN-Bold.ttf
├── map_styles/
│   ├── light.json              # Light theme MapLibre style
│   └── dark.json               # Dark theme MapLibre style
├── dev/
│   └── lane_cases.json         # Lane guidance data
└── images/
    ├── bg_splash_dark.jpg
    ├── bg_splash_light.jpg
    ├── bg_splash_dark_h.jpg
    ├── bg_splash_light_h.jpg
    ├── app_icon.png
    ├── raw-ai-results-found.png
    ├── raw_not_found.png
    ├── raw-fb-group-gift.png
    ├── raw-fb-group-gift-square.png
    ├── ev-charging-ccs2.jpg
    ├── ev-charging-gbt.jpg
    └── ev-charging-type2.jpg
```

### 5. Update Map Tile URLs

In `lib/core/app_config.dart`, replace the tile URLs with your own tile server:

```dart
static const String tileBaseUrl = 'https://your-tile-server.com/tiles';
static const String spriteUrl = 'https://your-tile-server.com/sprite/1/ofm';
static const String glyphsUrl = 'https://your-tile-server.com/fonts/{fontstack}/{range}.pbf';
```

## Building

### Debug APK

```bash
flutter build apk --debug
```

Output: `build/app/outputs/flutter-apk/app-debug.apk`

### Release APK (per ABI)

```bash
flutter build apk --release --split-per-abi
```

Outputs:
- `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`
- `build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk`
- `build/app/outputs/flutter-apk/app-x86_64-release.apk`

### Release App Bundle (for Play Store)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### Build with Flavor

```bash
flutter build apk --release --flavor arm64
flutter build apk --release --flavor arm
```

## Key Features Implemented

1. **MapLibre GL Integration** - Custom vector tile styles from original app
2. **Lane Guidance** - Parses lane_cases.json for intersection lane visualization
3. **Dark/Light Themes** - Based on original MapLibre styles
4. **Location Tracking** - Foreground service with high-accuracy GPS
5. **Firebase Integration** - Analytics, Auth, Remote Config, App Check
6. **Lottie Animations** - AI loader, route finding, robot search
7. **Offline Map Support** - MapLibre offline plugin integration
8. **Multi-language** - Vietnamese (primary) + English

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── firebase_options.dart              # Firebase config
├── core/
│   ├── app_config.dart                # API URLs, constants
│   ├── theme/
│   │   └── app_theme.dart             # Light/dark themes
│   └── services/
│       ├── location_service.dart      # GPS tracking
│       ├── map_style_service.dart     # MapLibre style management
│       ├── lane_service.dart          # Lane guidance data
│       └── background_service.dart    # Foreground service
├── features/
│   ├── splash/
│   │   └── presentation/screens/splash_screen.dart
│   ├── onboarding/
│   │   └── presentation/screens/onboarding_screen.dart
│   └── map/
│       ├── presentation/screens/map_screen.dart
│       └── presentation/widgets/
│           ├── map_controls.dart
│           ├── lane_guidance_overlay.dart
│           └── bottom_sheet_panel.dart
```

## Differences from Original APK

| Feature | Original | Clone |
|---------|----------|-------|
| Package ID | vn.aimap.android.app | vn.aimap.android.app (same) |
| Map Engine | MapLibre Native | maplibre_gl Flutter plugin |
| Lane Data | Embedded JSON | assets/dev/lane_cases.json |
| Animations | Lottie (assets/anim) | Lottie (assets/anim) |
| Fonts | Custom TTF/OTF | Google Fonts + bundled fonts |
| Backend | api.aimaps.vn | Configurable in app_config.dart |
| License | PairIP | Optional (commented out) |

## Troubleshooting

### MapLibre Native Library Issues

If you get native library errors:
```bash
flutter clean
flutter pub get
cd android
./gradlew clean
cd ..
flutter build apk --release
```

### Missing Fonts

Download Google Sans Flex from Google Fonts and place in `assets/fonts/`

### Firebase Not Working

1. Verify `google-services.json` is in `android/app/`
2. Check package name matches: `vn.aimap.android.app`
3. Enable required APIs in Firebase Console

### Lane Guidance Not Showing

1. Ensure `lane_cases.json` is in `assets/dev/`
2. Check zoom level >= 14 (AppConfig.laneGuidanceMinZoom)
3. Verify location is within Vietnam bounds

## License

This is a clone for educational purposes. The original AI Maps app is proprietary.
Replace all assets, API endpoints, and Firebase config with your own for production use.