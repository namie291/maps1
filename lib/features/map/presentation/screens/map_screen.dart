import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:provider/provider.dart';
import '../../../core/services/location_service.dart';
import '../../../core/services/map_style_service.dart';
import '../../../core/services/lane_service.dart';
import '../../../core/app_config.dart';
import '../../map/presentation/widgets/map_controls.dart';
import '../../map/presentation/widgets/lane_guidance_overlay.dart';
import '../../map/presentation/widgets/bottom_sheet_panel.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  MapLibreMapController? _mapController;
  LocationService? _locationService;
  MapStyleService? _mapStyleService;
  LaneService? _laneService;

  LatLng _currentMapCenter = const LatLng(16.0544, 108.2022); // Da Nang, Vietnam
  double _currentZoom = 12.0;
  bool _isMapReady = false;
  bool _isTrackingLocation = false;

  @override
  void initState() {
    super.initState();
    _locationService = context.read<LocationService>();
    _mapStyleService = context.read<MapStyleService>();
    _laneService = context.read<LaneService>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startLocationTracking();
    });
  }

  Future<void> _startLocationTracking() async {
    final started = await _locationService?.startTracking();
    if (started == true) {
      setState(() => _isTrackingLocation = true);

      _locationService?.addListener(_onLocationUpdate);
    }
  }

  void _onLocationUpdate() {
    if (_locationService?.currentPosition != null && _isMapReady && _mapController != null) {
      final position = _locationService!.currentPosition!;
      final newCenter = LatLng(position.latitude, position.longitude);

      // Only animate if far from current center
      final distance = _calculateDistance(_currentMapCenter, newCenter);
      if (distance > 100) { // 100 meters
        _mapController!.animateCamera(
          CameraUpdate.newLatLng(newCenter),
          duration: const Duration(milliseconds: 500),
        );
        _currentMapCenter = newCenter;
      }
    }
  }

  double _calculateDistance(LatLng a, LatLng b) {
    const double earthRadius = 6371000;
    final dLat = _degToRad(b.latitude - a.latitude);
    final dLon = _degToRad(b.longitude - a.longitude);
    final lat1 = _degToRad(a.latitude);
    final lat2 = _degToRad(b.latitude);

    final sinDlat = (dLat / 2).sin();
    final sinDlon = (dLon / 2).sin();
    final aVal = sinDlat * sinDlat + lat1.cos() * lat2.cos() * sinDlon * sinDlon;
    final c = 2 * aVal.sqrt().asin();
    return earthRadius * c;
  }

  double _degToRad(double deg) => deg * 3.141592653589793 / 180.0;

  void _onMapCreated(MapLibreMapController controller) {
    _mapController = controller;
    _isMapReady = true;

    // Set initial style
    if (_mapStyleService?.currentStyle != null) {
      controller.setStyleString(_mapStyleService!.currentStyle!);
    }

    // Add location layer
    _addLocationLayer();

    // Move to initial position
    if (_locationService?.currentPosition != null) {
      final pos = _locationService!.currentPosition!;
      controller.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(pos.latitude, pos.longitude),
          14.0,
        ),
      );
    }
  }

  void _onMapStyleChanged(Map<String, dynamic> style) {
    _mapController?.setStyleString(style);
  }

  void _onCameraMove(CameraPosition position) {
    _currentMapCenter = position.target;
    _currentZoom = position.zoom;
  }

  void _onCameraIdle() {
    // Load lane guidance for current view
    if (_currentZoom >= AppConfig.laneGuidanceMinZoom) {
      _loadLaneGuidanceForView();
    }
  }

  void _loadLaneGuidanceForView() {
    final cases = _laneService?.findNearbyCases(
      _currentMapCenter.latitude,
      _currentMapCenter.longitude,
      radiusKm: 2.0,
      limit: 10,
    );
    // Update lane guidance overlay
    // This would be connected to the overlay widget
  }

  void _addLocationLayer() {
    if (_mapController == null) return;

    // Add user location indicator
    _mapController!.addSymbol(
      'user-location',
      const LatLng(0, 0), // Will be updated
      const SymbolOptions(
        iconImage: 'user-location-icon',
        iconSize: 1.0,
        iconAllowOverlap: true,
      ),
    );
  }

  void _updateUserLocation(Position position) {
    if (_mapController == null) return;

    _mapController!.updateSymbol(
      'user-location',
      LatLng(position.latitude, position.longitude),
      const SymbolOptions(
        iconImage: 'user-location-icon',
        iconSize: 1.0,
        iconAllowOverlap: true,
        iconRotation: position.heading,
      ),
    );
  }

  Future<void> _toggleTheme() async {
    await _mapStyleService?.toggleTheme();
    if (_mapStyleService?.currentStyle != null) {
      _mapController?.setStyleString(_mapStyleService!.currentStyle!);
    }
  }

  Future<void> _centerOnUser() async {
    final position = await _locationService?.getCurrentPosition();
    if (position != null && _mapController != null) {
      _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(position.latitude, position.longitude),
          16.0,
        ),
      );
    }
  }

  @override
  void dispose() {
    _locationService?.removeListener(_onLocationUpdate);
    _locationService?.stopTracking();
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mapStyleService = context.watch<MapStyleService>();
    final locationService = context.watch<LocationService>();
    final laneService = context.watch<LaneService>();

    return Scaffold(
      body: Stack(
        children: [
          // Map
          MapLibreMap(
            initialCameraPosition: CameraPosition(
              target: _currentMapCenter,
              zoom: _currentZoom,
            ),
            onMapCreated: _onMapCreated,
            onCameraMove: _onCameraMove,
            onCameraIdle: _onCameraIdle,
            onStyleLoaded: _onMapStyleChanged,
            myLocationEnabled: true,
            myLocationTrackingMode: MyLocationTrackingMode.tracking,
            compassEnabled: true,
            rotateGesturesEnabled: true,
            tiltGesturesEnabled: true,
            scrollGesturesEnabled: true,
            zoomGesturesEnabled: true,
            doubleTapGesturesEnabled: true,
            styleString: mapStyleService.currentStyle,
          ),

          // Top controls
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 16,
            right: 16,
            child: MapControls(
              onThemeToggle: _toggleTheme,
              onCenterUser: _centerOnUser,
              isDarkMode: mapStyleService.isDarkMode,
              isTracking: _isTrackingLocation,
            ),
          ),

          // Lane guidance overlay
          if (laneService.loadedCount > 0 && _currentZoom >= AppConfig.laneGuidanceMinZoom)
            Positioned(
              top: MediaQuery.of(context).padding.top + 80,
              left: 16,
              right: 16,
              child: LaneGuidanceOverlay(
                laneCases: laneService.laneCases.take(3).toList(),
                currentLocation: locationService.currentPosition,
              ),
            ),

          // Bottom sheet
          const BottomSheetPanel(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _centerOnUser,
        child: const Icon(Icons.my_location),
      ),
    );
  }
}