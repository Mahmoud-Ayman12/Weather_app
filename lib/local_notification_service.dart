import 'package:flutter/animation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:weather_app/utils/weather_helper.dart';

class LocalNotificationService {
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static onTap(NotificationResponse notificationResponse) {}

  // initialization notification
  static Future init() async {
    InitializationSettings settings = const InitializationSettings(
      android: AndroidInitializationSettings("@mipmap/ic_launcher"),
      iOS: DarwinInitializationSettings(),
    );
    await flutterLocalNotificationsPlugin.initialize(
      settings: settings,
      onDidReceiveBackgroundNotificationResponse: onTap,
      onDidReceiveNotificationResponse: onTap,
    );
    final androidTmplement = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidTmplement?.requestNotificationsPermission();
    await androidTmplement?.requestExactAlarmsPermission();
  }

  // basic notification
  // static Future basicNotification() async {
  //   NotificationDetails details = NotificationDetails(
  //     android: AndroidNotificationDetails(
  //       "id 1",
  //       "Weather",
  //       importance: Importance.max,
  //       priority: Priority.high,
  //       playSound: true,
  //     ),
  //   );
  //   await flutterLocalNotificationsPlugin.show(
  //     id: 1,
  //     title: "Weather Notification",
  //     body: "Basic Notification",
  //     notificationDetails: details,
  //   );
  // }

  //Repeat Notification
  // static Future repeatNotification() async {
  //   NotificationDetails details = NotificationDetails(
  //     android: AndroidNotificationDetails(
  //       "id 3",
  //       "Weather r",
  //       importance: Importance.max,
  //       priority: Priority.high,
  //       playSound: true,
  //     ),
  //   );
  //   await flutterLocalNotificationsPlugin.periodicallyShow(
  //     id: 2,
  //     repeatInterval: RepeatInterval.everyMinute,
  //     title: "Weather Notification",
  //     body: "Repeat Notification",
  //     notificationDetails: details,
  //     androidScheduleMode: AndroidScheduleMode.alarmClock,
  //   );
  // }

  //scheduled Notification

  static Future scheduledNotification(
    String title,
    String title2,
    double current,
    int w,
    dynamic isDaycurrent,
  ) async {
    tz.initializeTimeZones();
    final timeZoneInfo = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneInfo.identifier));
    var currentTime = tz.TZDateTime.now(tz.local);
    var scheduledTime = tz.TZDateTime(
      tz.local,
      currentTime.year,
      currentTime.month,
      currentTime.day,
      8,
      30,
    );
    if (scheduledTime.isBefore(currentTime)) {
      scheduledTime = scheduledTime.add(Duration(days: 1));
    }
    AndroidNotificationDetails android = AndroidNotificationDetails(
      "id 4",
      "Weather Scheduled Notification",
      color: Color(0x00FFFFFF),
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      largeIcon: DrawableResourceAndroidBitmap(
        WeatherHelper.image(w, isDaycurrent).split("/").last.split('.').first,
      ),
    );
    NotificationDetails details = NotificationDetails(android: android);
    await flutterLocalNotificationsPlugin.zonedSchedule(
      id: 3,
      scheduledDate: scheduledTime,
      title: "Weather In $title",
      body:
          '${current.toInt().toString()}° now . ${WeatherHelper.text(w)} . See full forcase',
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }
}
