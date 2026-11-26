import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../app_config.dart';

class LocationService extends ChangeNotifier {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  static LocationService get instance => _instance;

  Position? _currentPosition;
  StreamSubscription<Position>? _positionStream;
  bool _isTracking = false;
  LocationAccuracy _currentAccuracy = LocationAccuracy.high;

  Position? get currentPosition => _currentPosition;
  bool get isTracking => _isTracking;
  LocationAccuracy get currentAccuracy => _currentAccuracy;

  Future<void> initialize() async {
    await _requestPermissions();
    await _getLastKnownPosition();
  }

  Future<bool> _requestPermissions() async {
    final status = await Permission.locationWhenInUse.request();
    if (status.isGranted) {
      final alwaysStatus = await Permission.locationAlways.request();
      return alwaysStatus.isGranted;
    }
    return false;
  }

  Future<void> _getLastKnownPosition() async {
    try {
      final position = await Geolocator.getLastKnownPosition();
      if (position != null) {
        _currentPosition = position;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error getting last known position: $e');
    }
  }

  Future<bool> startTracking({LocationAccuracy accuracy = LocationAccuracy.high}) async {
    if (_isTracking) return true;

    final hasPermission = await _requestPermissions();
    if (!hasPermission) {
      debugPrint('Location permission denied');
      return false;
    }

    _currentAccuracy = accuracy;

    final locationSettings = LocationSettings(
      accuracy: accuracy,
      distanceFilter: 0,
      timeLimit: Duration(milliseconds: AppConfig.locationUpdateInterval),
    );

    try {
      _positionStream = Geolocator.getPositionStream(locationSettings: locationSettings).listen(
        (Position position) {
          _currentPosition = position;
          notifyListeners();
        },
        onError: (error) {
          debugPrint('Location stream error: $error');
        },
      );

      _isTracking = true;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error starting location tracking: $e');
      return false;
    }
  }

  Future<void> stopTracking() async {
    await _positionStream?.cancel();
    _positionStream = null;
    _isTracking = false;
    notifyListeners();
  }

  Future<Position?> getCurrentPosition({Duration? timeout}) async {
    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: _currentAccuracy,
        timeLimit: timeout ?? Duration(seconds: 10),
      );
    } catch (e) {
      debugPrint('Error getting current position: $e');
      return _currentPosition;
    }
  }

  Future<double> calculateDistance(double lat1, double lon1, double lat2, double lon2) async {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }

  Future<double> calculateBearing(double lat1, double lon1, double lat2, double lon2) async {
    return Geolocator.bearingBetween(lat1, lon1, lat2, lon2);
  }

  bool isWithinVietnamBounds(Position position) {
    return position.latitude >= AppConfig.minLat &&
           position.latitude <= AppConfig.maxLat &&
           position.longitude >= AppConfig.minLon &&
           position.longitude <= AppConfig.maxLon;
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }
}