import 'package:flutter/foundation.dart';

class NotificationService {
  static Future<void> initialize() async {
    // Configuration simplifiée pour le moment
    debugPrint('NotificationService initialized');
  }

  static Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    debugPrint('Notification: $title - $body');
  }

  static Future<void> cancelAllNotifications() async {
    debugPrint('All notifications cancelled');
  }

  static Future<void> cancelNotification(int id) async {
    debugPrint('Notification $id cancelled');
  }

  static Future<bool> areNotificationsEnabled() async {
    return true; // Simplifié pour le moment
  }

  static Future<String?> getFCMToken() async {
    return 'fake_token'; // Simplifié pour le moment
  }

  static Future<String?> getOneSignalUserId() async {
    return 'fake_user_id'; // Simplifié pour le moment
  }
}
