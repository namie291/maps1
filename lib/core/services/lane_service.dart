import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../../app_config.dart';

class LaneCase {
  final int id;
  final String layout;
  final List<List<String>> lanes;
  final int count;
  final String source;
  final double lat;
  final double lon;
  final double bearing;
  final String road;
  final String highway;
  final int osmWayId;
  final int oneway;
  final List<List<double>> way;

  LaneCase({
    required this.id,
    required this.layout,
    required this.lanes,
    required this.count,
    required this.source,
    required this.lat,
    required this.lon,
    required this.bearing,
    required this.road,
    required this.highway,
    required this.osmWayId,
    required this.oneway,
    required this.way,
  });

  factory LaneCase.fromJson(Map<String, dynamic> json) {
    return LaneCase(
      id: json['id'] as int,
      layout: json['layout'] as String,
      lanes: (json['lanes'] as List<dynamic>).map((l) => (l as List<dynamic>).map((e) => e as String).toList()).toList(),
      count: json['count'] as int,
      source: json['source'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      bearing: (json['bearing'] as num).toDouble(),
      road: json['road'] as String,
      highway: json['highway'] as String,
      osmWayId: json['osm_way_id'] as int,
      oneway: json['oneway'] as int,
      way: (json['way'] as List<dynamic>).map((w) => (w as List<dynamic>).map((e) => (e as num).toDouble()).toList()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'layout': layout,
      'lanes': lanes,
      'count': count,
      'source': source,
      'lat': lat,
      'lon': lon,
      'bearing': bearing,
      'road': road,
      'highway': highway,
      'osm_way_id': osmWayId,
      'oneway': oneway,
      'way': way,
    };
  }

  String get primaryLane => lanes.isNotEmpty ? lanes.first.join(', ') : '';
  bool get isComplex => lanes.length > 1 || lanes.any((l) => l.length > 1);
}

class LaneService extends ChangeNotifier {
  static final LaneService _instance = LaneService._internal();
  factory LaneService() => _instance;
  LaneService._internal();

  static LaneService get instance => _instance;

  List<LaneCase> _laneCases = [];
  bool _isLoading = false;
  int _loadedCount = 0;

  List<LaneCase> get laneCases => _laneCases;
  bool get isLoading => _isLoading;
  int get loadedCount => _loadedCount;

  Future<void> initialize() async {
    await loadLaneCases();
  }

  Future<void> loadLaneCases() async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      final jsonString = await rootBundle.loadString('assets/dev/lane_cases.json');
      final data = jsonDecode(jsonString) as Map<String, dynamic>;

      final cases = (data['cases'] as List<dynamic>)
          .map((json) => LaneCase.fromJson(json as Map<String, dynamic>))
          .toList();

      // Sort by count (most common first) and limit
      cases.sort((a, b) => b.count.compareTo(a.count));
      _laneCases = cases.take(AppConfig.maxLaneCasesToLoad).toList();
      _loadedCount = _laneCases.length;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading lane cases: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  List<LaneCase> findNearbyCases(double lat, double lon, {double radiusKm = 5.0, int limit = 10}) {
    final results = <LaneCase>[];

    for (final case_ in _laneCases) {
      final distance = _calculateDistance(lat, lon, case_.lat, case_.lon);
      if (distance <= radiusKm * 1000) {
        results.add(case_);
      }
    }

    results.sort((a, b) {
      final distA = _calculateDistance(lat, lon, a.lat, a.lon);
      final distB = _calculateDistance(lat, lon, b.lat, b.lon);
      return distA.compareTo(distB);
    });

    return results.take(limit).toList();
  }

  List<LaneCase> findCasesByRoad(String roadName, {int limit = 20}) {
    final results = _laneCases
        .where((c) => c.road.toLowerCase().contains(roadName.toLowerCase()))
        .take(limit)
        .toList();
    return results;
  }

  List<LaneCase> findCasesByLayout(String layout, {int limit = 20}) {
    final results = _laneCases
        .where((c) => c.layout == layout)
        .take(limit)
        .toList();
    return results;
  }

  List<LaneCase> getCasesForNavigation(List<List<double>> routeCoords, {double thresholdMeters = 50.0}) {
    final results = <LaneCase>[];
    final seenIds = <int>{};

    for (final coord in routeCoords) {
      final nearby = findNearbyCases(coord[1], coord[0], radiusKm: thresholdMeters / 1000, limit: 5);
      for (final case_ in nearby) {
        if (!seenIds.contains(case_.id)) {
          results.add(case_);
          seenIds.add(case_.id);
        }
      }
    }

    return results;
  }

  LaneCase? getBestMatchForManeuver(String maneuverType, double lat, double lon, double bearing) {
    final nearby = findNearbyCases(lat, lon, radiusKm: 1.0, limit: 20);

    for (final case_ in nearby) {
      final bearingDiff = _calculateBearingDifference(bearing, case_.bearing);
      if (bearingDiff < 30 && case_.layout.contains(maneuverType)) {
        return case_;
      }
    }

    // Fallback: any case with matching maneuver type
    for (final case_ in nearby) {
      if (case_.layout.contains(maneuverType)) {
        return case_;
      }
    }

    return null;
  }

  Map<String, int> getLayoutStatistics() {
    final stats = <String, int>{};
    for (final case_ in _laneCases) {
      stats[case_.layout] = (stats[case_.layout] ?? 0) + case_.count;
    }
    return stats;
  }

  Map<String, int> getSourceStatistics() {
    final stats = <String, int>{};
    for (final case_ in _laneCases) {
      stats[case_.source] = (stats[case_.source] ?? 0) + case_.count;
    }
    return stats;
  }

  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const double earthRadius = 6371000; // meters
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a = (dLat / 2).sin() * (dLat / 2).sin() +
        _degToRad(lat1).cos() * _degToRad(lat2).cos() *
        (dLon / 2).sin() * (dLon / 2).sin();
    final c = 2 * a.sqrt().asin();
    return earthRadius * c;
  }

  double _calculateBearingDifference(double bearing1, double bearing2) {
    double diff = (bearing1 - bearing2).abs();
    if (diff > 180) diff = 360 - diff;
    return diff;
  }

  double _degToRad(double deg) => deg * 3.141592653589793 / 180.0;
}

extension on double {
  double sin() => (this * 3.141592653589793 / 180.0).sin();
  double cos() => (this * 3.141592653589793 / 180.0).cos();
  double sqrt() => this < 0 ? 0 : this.sqrtNative();
  double asin() => this.asinNative();
  double sqrtNative() => this < 0 ? 0 : this.sqrtDouble();
  double asinNative() => this.asinDouble();
  double sqrtDouble() {
    double x = this;
    double y = 1.0;
    while ((x - y).abs() > 1e-10) {
      y = (x + this / x) / 2;
      x = y;
    }
    return x;
  }
  double asinDouble() {
    if (this < -1 || this > 1) return double.nan;
    if (this == 1) return 1.5707963267948966;
    if (this == -1) return -1.5707963267948966;
    double x = this;
    double result = x;
    double term = x;
    int n = 1;
    while (term.abs() > 1e-15) {
      term *= x * x * (2 * n - 1) / (2 * n);
      result += term / (2 * n + 1);
      n++;
    }
    return result;
  }
}