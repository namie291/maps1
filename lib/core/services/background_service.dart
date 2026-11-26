import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_background_service_android/flutter_background_service_android.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../app_config.dart';

class BackgroundService {
  static final BackgroundService _instance = BackgroundService._internal();
  factory BackgroundService() => _instance;
  BackgroundService._internal();

  static BackgroundService get instance => _instance;

  final FlutterBackgroundService _service = FlutterBackgroundService();
  FlutterLocalNotificationsPlugin? _notifications;
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  Future<void> initialize() async {
    if (_isInitialized) return;

    _notifications = FlutterLocalNotificationsPlugin();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings();
    const initSettings = InitializationSettings(android: androidInit, iOS: iosInit);

    await _notifications!.initialize(initSettings);

    await _setupService();
    await _requestPermissions();

    _isInitialized = true;
  }

  Future<void> _requestPermissions() async {
    await Permission.notification.request();
    await Permission.locationAlways.request();
    await Permission.foregroundService.request();
    await Permission.foregroundServiceLocation.request();
  }

  Future<void> _setupService() async {
    await _service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: _onStart,
        autoStart: true,
        isForegroundMode: true,
        notificationChannelId: AppConfig.backgroundServiceChannel,
        initialNotificationTitle: 'AI Maps',
        initialNotificationContent: 'Running in background',
        foregroundServiceNotificationId: AppConfig.foregroundServiceNotificationId,
        foregroundServiceTypes: [
          AndroidForegroundType.location,
          AndroidForegroundType.dataSync,
        ],
      ),
      iosConfiguration: IosConfiguration(
        autoStart: true,
        onForeground: _onIosForeground,
        onBackground: _onIosBackground,
      ),
    );
  }

  @pragma('vm:entry-point')
  static void _onStart(ServiceInstance service) async {
    DartPluginRegistrant.ensureInitialized();

    final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

    if (service is AndroidServiceInstance) {
      service.on('setAsForeground').listen((event) {
        service.setAsForegroundService();
      });

      service.on('setAsBackground').listen((event) {
        service.setAsBackgroundService();
      });
    }

    service.on('stopService').listen((event) {
      service.stopSelf();
    });

    // Periodic location updates
    Timer.periodic(const Duration(seconds: 30), (timer) async {
      if (!(service is AndroidServiceInstance)) return;

      // Update notification
      service.setForegroundNotificationInfo(
        title: 'AI Maps',
        content: 'Tracking location...',
      );
    });
  }

  @pragma('vm:entry-point')
  static Future<bool> _onIosForeground(ServiceInstance service) async {
    return true;
  }

  @pragma('vm:entry-point')
  static bool _onIosBackground(ServiceInstance service) {
    return true;
  }

  Future<void> startService() async {
    await _service.startService();
  }

  Future<void> stopService() async {
    _service.invoke('stopService');
  }

  Future<void> setForegroundMode(bool foreground) async {
    if (foreground) {
      _service.invoke('setAsForeground');
    } else {
      _service.invoke('setAsBackground');
    }
  }

  Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'aimaps_background',
      'AI Maps Background',
      channelDescription: 'Background service notifications',
      importance: Importance.low,
      priority: Priority.low,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _notifications?.show(
      AppConfig.foregroundServiceNotificationId,
      title,
      body,
      details,
      payload: payload,
    );
  }

  Future<void> updateForegroundNotification({
    required String title,
    required String body,
  }) async {
    if (_service is AndroidServiceInstance) {
      final androidService = _service as AndroidServiceInstance;
      androidService.setForegroundNotificationInfo(
        title: title,
        content: body,
      );
    }
  }
}