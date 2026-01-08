import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../core/constants/app_constants.dart';
import '../../firebase_options.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
}

class NotificationService {
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'fat_push_notifications',
    'Notifications',
    description: 'Notifications de l\'application Président FAT',
    importance: Importance.high,
  );

  static GlobalKey<NavigatorState>? _navigatorKey;

  static void setNavigatorKey(GlobalKey<NavigatorState> navigatorKey) {
    _navigatorKey = navigatorKey;
  }

  static Future<void> initialize({required bool enableNotifications}) async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    await _initializeLocalNotifications();
    await _requestPermissions();

    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageTap);

    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageTap(initialMessage);
    }

    await setNotificationsEnabled(enableNotifications);
  }

  static Future<void> setNotificationsEnabled(bool enabled) async {
    if (enabled) {
      for (final topic in AppConstants.fcmTopics) {
        await FirebaseMessaging.instance.subscribeToTopic(_withPrefix(topic));
      }
    } else {
      for (final topic in AppConstants.fcmTopics) {
        await FirebaseMessaging.instance.unsubscribeFromTopic(_withPrefix(topic));
      }
    }
  }

  static Future<String?> getFCMToken() async {
    return FirebaseMessaging.instance.getToken();
  }

  static Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();

    await _localNotifications.initialize(
      const InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      ),
      onDidReceiveNotificationResponse: (details) {
        if (details.payload == null) return;
        _handlePayload(details.payload!);
      },
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);
  }

  static Future<void> _requestPermissions() async {
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  static void _handleForegroundMessage(RemoteMessage message) {
    final notification = message.notification;
    if (notification == null) return;

    _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          icon: '@mipmap/ic_launcher',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      payload: jsonEncode(message.data),
    );
  }

  static void _handleMessageTap(RemoteMessage message) {
    _navigateFromData(message.data);
  }

  static void _handlePayload(String payload) {
    try {
      final data = jsonDecode(payload) as Map<String, dynamic>;
      _navigateFromData(data);
    } catch (e) {
      debugPrint('Notification payload parse error: $e');
    }
  }

  static void _navigateFromData(Map<String, dynamic> data) {
    final navigator = _navigatorKey?.currentState;
    if (navigator == null) return;

    final type = data['type']?.toString();
    final route = _routeForType(type);

    navigator.pushNamed(route);
  }

  static String _routeForType(String? type) {
    switch (type) {
      case 'news':
        return '/news';
      case 'speech':
      case 'speeches':
        return '/speeches';
      case 'quote':
      case 'quotes':
        return '/quotes';
      case 'video':
      case 'videos':
        return '/videos';
      case 'photo':
      case 'gallery':
        return '/gallery';
      case 'act':
      case 'acts':
        return '/acts';
      default:
        return '/main';
    }
  }

  static String _withPrefix(String topic) {
    return '${AppConstants.fcmTopicPrefix}$topic';
  }
}
