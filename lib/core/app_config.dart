class AppConfig {
  // API Configuration
  static const String baseApiUrl = 'https://api.aimaps.vn';
  static const String tileBaseUrl = 'https://api.aimaps.vn/tiles';
  static const String spriteUrl = 'https://api.aimaps.vn/sprite/1/ofm';
  static const String glyphsUrl = 'https://api.aimaps.vn/fonts/{fontstack}/{range}.pbf';

  // Tile versions
  static const int hillshadeVersion = 1;
  static const int basemapVersion = 5;
  static const int landcoverVersion = 1;

  // Map bounds (Vietnam)
  static const double minLat = 6.0;
  static const double maxLat = 23.402135;
  static const double minLon = 102.095945;
  static const double maxLon = 117.0;

  // Map style layers
  static const String backgroundLayerId = 'background';
  static const String naturalEarthLayerId = 'natural_earth';
  static const String landcoverLayerId = 'landcover_satellite';

  // App info
  static const String appName = 'AI Maps';
  static const String packageName = 'vn.aimap.android.app';
  static const String version = '1.0.7';
  static const int versionCode = 16;

  // Feature flags
  static const bool enableFlutterEmbeddingViewsPreview = true;
  static const bool enableFirebaseAnalytics = true;
  static const bool enableCrashlytics = false;
  static const bool enableDeeplinking = true;

  // Cache settings
  static const int tileCacheMaxSize = 100 * 1024 * 1024; // 100MB
  static const int offlineMapMaxRegions = 10;

  // Animation settings
  static const int aiLoaderFrameRate = 30;
  static const int aiLoaderDuration = 3000; // ms

  // Lane guidance
  static const double laneGuidanceMinZoom = 14.0;
  static const int maxLaneCasesToLoad = 50000;

  // Location
  static const int locationUpdateInterval = 1000; // ms
  static const int locationFastestInterval = 500; // ms
  static const double locationAccuracyThreshold = 10.0; // meters

  // Background service
  static const String backgroundServiceChannel = 'vn.aimap.android.app/background';
  static const int foregroundServiceNotificationId = 888;
}

class MapStyleConfig {
  final String id;
  final String name;
  final String jsonAssetPath;
  final bool isDark;

  const MapStyleConfig({
    required this.id,
    required this.name,
    required this.jsonAssetPath,
    required this.isDark,
  });

  static const List<MapStyleConfig> availableStyles = [
    MapStyleConfig(
      id: 'light',
      name: 'Light',
      jsonAssetPath: 'assets/map_styles/light.json',
      isDark: false,
    ),
    MapStyleConfig(
      id: 'dark',
      name: 'Dark',
      jsonAssetPath: 'assets/map_styles/dark.json',
      isDark: true,
    ),
  ];
}