# AI Maps APK Analysis & Clone Project

## Original APK Analysis (AI-Maps_1.0.7_apkcube.apks)

### APK Structure
- **Format**: Android App Bundle (.apks) with split APKs
- **Base APK**: 13.1 MB (classes.dex: 8.3 MB)
- **Architecture Splits**: arm64-v8a (38 MB), armeabi-v7a (4.5 MB)
- **Density Splits**: ldpi, mdpi, hdpi, xhdpi, xxhdpi, xxxhdpi, tvdpi
- **Language Splits**: 28 languages (ar, de, en, es, et, fi, fr, hi, hu, in, it, ja, ko, ms, nl, pl, pt, ru, sv, th, tr, uk, vi, zh, etc.)

### App Identity
- **Package**: `vn.aimap.android.app`
- **Version**: 1.0.7 (versionCode: 16)
- **Target SDK**: 34, Min SDK: 24
- **Framework**: Flutter 3.x (embedding v2)

### Signing
- **Schemes**: v2 + v3 signing
- **Certificate SHA256**: `f3f553c481af9fff67c397cdc16b156bcfe6077d5897753405095dcf9076756f`
- **Source Stamp**: Present (certificate SHA256: `3257d599a49d2c961a471ca9843f59d341a405884583fc087df4237b733bbd6d`)

### Permissions
```
ACCESS_COARSE_LOCATION
ACCESS_FINE_LOCATION
ACCESS_NETWORK_STATE
ACCESS_WIFI_STATE
BIND_JOB_SERVICE
DUMP
FOREGROUND_SERVICE
FOREGROUND_SERVICE_LOCATION
INTERNET
POST_NOTIFICATIONS
POST_PROMOTED_NOTIFICATIONS
RECORD_AUDIO
USE_BIOMETRIC
USE_FINGERPRINT
VIBRATE
WAKE_LOCK
```

### Key Components

#### Activities
- `vn.aimap.android.app.MainActivity` (launcher)
- `vn.aimap.android.app.DriveService`
- `vn.aimap.android.app.ParkNoticeReceiver`
- `vn.aimap.android.app.ShareReceiverActivity`
- `com.pairip.licensecheck.LicenseActivity`
- `com.google.android.gms.auth.api.signin.internal.SignInHubActivity`
- `com.google.android.gms.common.api.GoogleApiActivity`
- `io.flutter.plugins.urllauncher.WebViewActivity`
- `com.pichillilorenzo.flutter_inappwebview_android.chrome_custom_tabs.ChromeCustomTabsActivity`
- `com.pichillilorenzo.flutter_inappwebview_android.in_app_browser.InAppBrowserActivity`

#### Services
- `com.baseflow.geolocator.GeolocatorLocationService`
- `org.maplibre.android.plugins.offline.OfflineDownloadService`
- `com.google.firebase.messaging.FirebaseMessagingService`
- `com.google.firebase.measurement.AppMeasurementService`
- `com.google.firebase.measurement.AppMeasurementJobService`

#### Receivers
- `com.google.firebase.measurement.AppMeasurementReceiver`
- `vn.aimap.android.app.ParkNoticeReceiver`
- `vn.aimap.android.app.DriveReceiver`
- `com.pichillilorenzo.flutter_inappwebview_android.chrome_custom_tabs.ActionBroadcastReceiver`

#### Providers
- `com.google.firebase.provider.FirebaseInitProvider`
- `androidx.startup.InitializationProvider`
- `vn.aimap.android.app.firebaseinitprovider`
- `io.flutter.plugins.imagepicker.ImagePickerFileProvider`
- `dev.fluttercommunity.plus.share.ShareFileProvider`

### Map Configuration (from MapLibre styles)

#### Tile Sources
- **Hillshade**: `https://api.aimaps.vn/tiles/1/hillshade/{z}/{x}/{y}.png`
- **Basemap (Vector)**: `https://api.aimaps.vn/tiles/5/basemap/{z}/{x}/{y}.pbf`
- **Landcover**: `https://api.aimaps.vn/tiles/1/landcover/{z}/{x}/{y}.pbf`
- **Bounds**: Vietnam (102.095945, 6.0, 117.0, 23.402135)

#### Style URLs
- **Sprite**: `https://api.aimaps.vn/sprite/1/ofm`
- **Glyphs**: `https://api.aimaps.vn/fonts/{fontstack}/{range}.pbf`

#### Key Layers
- Background (interpolated colors for zoom levels)
- Natural Earth (hillshade raster)
- Landcover (forest, land use)
- Landuse (hospital, school, park, etc.)
- Water, waterway
- Road network (motorway, trunk, primary, secondary, tertiary, residential, service)
- Buildings
- POIs
- Place labels
- Road labels
- Admin boundaries
- Transit
- Country labels (Vietnam archipelagos: Hoang Sa, Truong Sa)

### Lane Guidance Data
- **File**: `assets/dev/lane_cases.json`
- **Generated**: 2026-09-16
- **Sources**: Waze, GOFA
- **Total Cases**: 50,000+
- **Layout Types**: left, right, through, left|right, left|through, through|right, left|through|right, etc.
- **Fields**: id, layout, lanes, count, source, lat, lon, bearing, road, highway, osm_way_id, oneway, way geometry

### Animations (Lottie)
- `ai-loader.json` - Robot animation (Virtual Assistant, 90 frames @ 30fps)
- `finding-routes.lottie` - Route finding animation
- `robot-searching.lottie` - Search animation
- `compass-calibrate.json` - Compass calibration

### Fonts
1. **MaterialIcons** - `MaterialIcons-Regular.otf`
2. **Google Sans Flex** - 4 weights (Regular, Medium, SemiBold, Bold)
3. **D-DIN** - Bold
4. **Phosphor Bold** - `Phosphor-Bold.ttf`
5. **Phosphor Fill** - `Phosphor-Fill.ttf`
6. **CupertinoIcons** - `CupertinoIcons.ttf`
7. **Toastification Icons** - `Toastification_icons.ttf`

### Native Libraries
- **SQLite3** - `libsqlite3.so` (arm64, arm, x86, x86_64)
- **MapLibre Native** - `libmaplibre.so` (bundled via MapLibre plugin)

### Firebase Components
- Analytics
- Auth (Google Sign-In, Email/Password, Phone, Anonymous)
- Remote Config
- App Check (Play Integrity, reCAPTCHA, Debug)
- Installations
- Messaging (FCM)
- Firestore (implied)
- Crashlytics (not enabled)

### Third-party SDKs
- Google Play Services (Auth, Maps, Location, Firebase)
- MapLibre GL Native
- PairIP (license protection)
- Flutter InAppWebView
- Geolocator
- Share Plus
- Image Picker
- URL Launcher
- WebView Flutter
- Toastification

---

## Clone Project Structure

```
ai_maps_clone/
├── lib/
│   ├── main.dart                           # App entry point
│   ├── firebase_options.dart               # Firebase config (placeholder)
│   ├── core/
│   │   ├── app_config.dart                 # API URLs, constants, config
│   │   ├── theme/
│   │   │   └── app_theme.dart              # Light/dark themes (Google Sans Flex)
│   │   └── services/
│   │       ├── location_service.dart       # GPS tracking with Geolocator
│   │       ├── map_style_service.dart      # MapLibre style management
│   │       ├── lane_service.dart           # Lane guidance parser
│   │       └── background_service.dart     # Foreground service
│   └── features/
│       ├── splash/
│       │   └── presentation/screens/splash_screen.dart
│       ├── onboarding/
│       │   └── presentation/screens/onboarding_screen.dart
│       └── map/
│           ├── presentation/screens/map_screen.dart
│           └── presentation/widgets/
│               ├── map_controls.dart
│               ├── lane_guidance_overlay.dart
│               └── bottom_sheet_panel.dart
├── android/
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── AndroidManifest.xml         # Full manifest with all components
│   │   │   ├── kotlin/vn/aimap/android/app/MainActivity.kt
│   │   │   ├── res/xml/
│   │   │   │   ├── backup_rules.xml
│   │   │   │   ├── data_extraction_rules.xml
│   │   │   │   └── file_provider_paths.xml
│   │   ├── build.gradle                    # Gradle config with flavors
│   │   └── proguard-rules.pro
│   ├── build.gradle
│   ├── settings.gradle
│   └── gradle.properties
├── ios/
│   ├── Runner/
│   │   └── Info.plist
│   └── Podfile
├── assets/                                 # (to be populated)
│   ├── anim/
│   ├── fonts/
│   ├── map_styles/
│   ├── dev/
│   └── images/
├── pubspec.yaml
├── BUILD_INSTRUCTIONS.md
└── ANALYSIS_SUMMARY.md
```

---

## Key Implementation Details

### 1. MapLibre Style Injection
The clone dynamically injects runtime values into the MapLibre style JSON:
- Tile URLs with correct version numbers
- Sprite and glyphs URLs
- Theme-appropriate colors

### 2. Lane Guidance System
- Parses `lane_cases.json` into typed `LaneCase` objects
- Provides spatial queries (nearby, by road, by layout)
- Calculates bearing differences for maneuver matching
- Renders lane arrows using Phosphor icons

### 3. Theme System
- Complete Material 3 themes for light/dark
- Colors extracted from original MapLibre styles
- Google Sans Flex font family throughout
- Consistent component theming

### 4. Background Location
- Foreground service with notification
- High-accuracy GPS updates
- Battery-optimized intervals
- Proper Android 14+ foreground service types

### 5. Firebase Integration
- Analytics, Auth, Remote Config, App Check
- Play Integrity for App Check
- Proper initialization order in MainActivity

---

## Building the Clone

### Required Assets (Copy from Original APK or Create)

```bash
# From extracted APK:
cp -r /tmp/ai-maps-extract/base-apk-extracted/assets/anim/* ai_maps_clone/assets/anim/
cp -r /tmp/ai-maps-extract/base-apk-extracted/assets/fonts/* ai_maps_clone/assets/fonts/
cp /tmp/ai-maps-extract/base-apk-extracted/assets/flutter_assets/assets/map_styles/*.json ai_maps_clone/assets/map_styles/
cp /tmp/ai-maps-extract/base-apk-extracted/assets/flutter_assets/assets/dev/lane_cases.json ai_maps_clone/assets/dev/
cp /tmp/ai-maps-extract/base-apk-extracted/assets/flutter_assets/*.jpg ai_maps_clone/assets/images/
cp /tmp/ai-maps-extract/base-apk-extracted/assets/flutter_assets/*.png ai_maps_clone/assets/images/
```

### Firebase Setup
1. Create Firebase project
2. Add Android app: `vn.aimap.android.app`
3. Download `google-services.json` → `android/app/`
4. Update `lib/firebase_options.dart` with real credentials
5. Enable: Authentication, Remote Config, App Check (Play Integrity)

### Map Tiles
Replace `api.aimaps.vn` URLs in `lib/core/app_config.dart` with your own tile server.

### Build Commands
```bash
cd ai_maps_clone
flutter pub get
flutter build apk --release --split-per-abi
# or
flutter build appbundle --release
```

---

## Differences from Original

| Aspect | Original | Clone |
|--------|----------|-------|
| Map Engine | MapLibre Native (JNI) | maplibre_gl Flutter plugin |
| Language | Dart + Kotlin + C++ | Dart + Kotlin |
| License | PairIP | Optional (commented) |
| Backend | api.aimaps.vn | Configurable |
| Build System | Unknown | Gradle + Flutter |
| Distribution | APKS (splits) | APK/App Bundle |

---

## Next Steps for Production

1. **Replace all placeholder assets** with your own or properly licensed versions
2. **Configure your own tile server** (OpenMapTiles, MapTiler, or self-hosted)
3. **Set up Firebase** with your project credentials
4. **Generate signing keystore** and configure `keystore.properties`
5. **Test on physical devices** (location, map rendering, lane guidance)
6. **Add privacy policy** and data usage disclosures
7. **Configure Play Console** for release tracks
8. **Add crash reporting** (Firebase Crashlytics or Sentry)
9. **Implement offline map download** UI
10. **Add voice navigation** (TTS integration)

---

## License Notice

This analysis and clone are for educational/research purposes only. The original AI Maps app is proprietary software. All assets, API endpoints, and backend services belong to their respective owners. Replace all proprietary components before any distribution.