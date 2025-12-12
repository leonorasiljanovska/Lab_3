import 'dart:async';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _firebaseMessaging = FirebaseMessaging.instance;
  static final _localNotifications = FlutterLocalNotificationsPlugin();
  static Timer? _timer;

  static void startSecondsNotifications() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 15), (timer) {
      _localNotifications.show(
        1000,
        'Daily Recipe Reminder',
        'Check your random recipe of the day!',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'minute_channel',
            'Every Minute Notifications',
            importance: Importance.high,
          ),
        ),
      );
    });
  }



  static Future<void> initialize() async {
    tz.initializeTimeZones();
    await _firebaseMessaging.requestPermission();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);

    await _localNotifications.initialize(initSettings);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      if (notification != null) {
        _localNotifications.show(
          0,
          notification.title,
          notification.body,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'default_channel',
              'Default Notifications',
              importance: Importance.high,
            ),
          ),
        );
      }
    });

    startSecondsNotifications();
  }

  static Future<void> scheduleDailyReminder() async {
    const androidDetails = AndroidNotificationDetails(
      'daily_channel',
      'Daily Reminder',
      importance: Importance.high,
    );

    await _localNotifications.periodicallyShow(
      1,
      'Daily Recipe Reminder',
      'Check your random recipe of the day!',
      RepeatInterval.everyMinute,
      NotificationDetails(android: androidDetails),
    );
  }
}
