import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../../app_config.dart';

class MapStyleService extends ChangeNotifier {
  static final MapStyleService _instance = MapStyleService._internal();
  factory MapStyleService() => _instance;
  MapStyleService._internal();

  static MapStyleService get instance => _instance;

  Map<String, dynamic>? _currentStyle;
  String _currentStyleId = 'light';
  bool _isLoading = false;

  Map<String, dynamic>? get currentStyle => _currentStyle;
  String get currentStyleId => _currentStyleId;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _currentStyleId == 'dark';

  Future<void> initialize() async {
    await loadStyle('light');
  }

  Future<void> loadStyle(String styleId) async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      final config = MapStyleConfig.availableStyles.firstWhere(
        (s) => s.id == styleId,
        orElse: () => MapStyleConfig.availableStyles.first,
      );

      final jsonString = await rootBundle.loadString(config.jsonAssetPath);
      final style = jsonDecode(jsonString) as Map<String, dynamic>;

      // Inject runtime values
      _injectRuntimeValues(style);

      _currentStyle = style;
      _currentStyleId = styleId;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading map style: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  void _injectRuntimeValues(Map<String, dynamic> style) {
    // Update sprite and glyphs URLs
    style['sprite'] = AppConfig.spriteUrl;
    style['glyphs'] = AppConfig.glyphsUrl;

    // Update tile URLs with correct versions
    if (style['sources'] != null) {
      final sources = style['sources'] as Map<String, dynamic>;

      // Hillshade source
      if (sources['ne2_shaded'] != null) {
        sources['ne2_shaded']['tiles'] = [
          '${AppConfig.tileBaseUrl}/${AppConfig.hillshadeVersion}/hillshade/{z}/{x}/{y}.png'
        ];
      }

      // Basemap source
      if (sources['openmaptiles'] != null) {
        sources['openmaptiles']['tiles'] = [
          '${AppConfig.tileBaseUrl}/${AppConfig.basemapVersion}/basemap/{z}/{x}/{y}.pbf'
        ];
      }

      // Landcover source
      if (sources['landcover'] != null) {
        sources['landcover']['tiles'] = [
          '${AppConfig.tileBaseUrl}/${AppConfig.landcoverVersion}/landcover/{z}/{x}/{y}.pbf'
        ];
      }
    }
  }

  Future<void> toggleTheme() async {
    final newStyleId = _currentStyleId == 'light' ? 'dark' : 'light';
    await loadStyle(newStyleId);
  }

  Future<void> setStyle(String styleId) async {
    if (styleId != _currentStyleId) {
      await loadStyle(styleId);
    }
  }

  Map<String, dynamic>? getLayer(String layerId) {
    if (_currentStyle == null) return null;
    final layers = _currentStyle!['layers'] as List<dynamic>?;
    if (layers == null) return null;

    for (final layer in layers) {
      if (layer['id'] == layerId) {
        return layer as Map<String, dynamic>;
      }
    }
    return null;
  }

  List<Map<String, dynamic>> getLayersByType(String type) {
    if (_currentStyle == null) return [];
    final layers = _currentStyle!['layers'] as List<dynamic>?;
    if (layers == null) return [];

    return layers
        .where((layer) => layer['type'] == type)
        .cast<Map<String, dynamic>>()
        .toList();
  }

  List<Map<String, dynamic>> getLayersBySource(String sourceId) {
    if (_currentStyle == null) return [];
    final layers = _currentStyle!['layers'] as List<dynamic>?;
    if (layers == null) return [];

    return layers
        .where((layer) => layer['source'] == sourceId)
        .cast<Map<String, dynamic>>()
        .toList();
  }
}