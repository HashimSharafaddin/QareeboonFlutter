import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';


const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'Qareeboon_channel', // id
  'Qareeboon', // title
  description: 'Channel used for important notifications.',
  importance: Importance.high,
  playSound: true,
  enableVibration: true,
);

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

Future<void> initializeFlutterLocalNotificationsPlugin() async {
  var initializationSettingsAndroid = const AndroidInitializationSettings('@mipmap/ic_launcher');
  var initializationSettings = InitializationSettings(android: initializationSettingsAndroid);
  flutterLocalNotificationsPlugin.initialize( settings: initializationSettings);
  await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);
}


Future<void> showNotification(RemoteMessage message) async {
  AndroidNotificationDetails androidPlatformChannelSpecifics = AndroidNotificationDetails(
    channel.id,
    channel.name,
    channelDescription: channel.description,
    importance: Importance.max,
    icon: '@mipmap/ic_launcher',
    playSound: true,
    enableVibration: true,
    autoCancel: false,
    largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
    priority: Priority.high,
    showWhen: false,
  );

  NotificationDetails platformChannelSpecifics = NotificationDetails(
    android: androidPlatformChannelSpecifics,
    iOS: const DarwinNotificationDetails(sound: 'default'),
  );



  final notificationId = (message.hashCode.abs() & 0x7FFFFFFF).clamp(1, 0x7FFFFFFF);
  await flutterLocalNotificationsPlugin.show(
    id : notificationId,
    title:message.notification?.title ?? '',
    body:message.notification?.body ?? '',
    // notificationDetails:NotificationDetails(
    //   android: AndroidNotificationDetails(channelId, channelName)
    // )
    // platformChannelSpecifics,
    // payload: 'item x',,
  );
}
