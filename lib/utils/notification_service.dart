import 'package:firebase_core/firebase_core.dart';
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

  flutterLocalNotificationsPlugin.initialize(initializationSettings);

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);
}


Future<void> showNotification(RemoteMessage message) async {
  AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
    channel.id, // Use your own channel ID
    channel.name, // Use your own channel ID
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



  await flutterLocalNotificationsPlugin.show(
    message.notification.hashCode ?? 1,
    message.notification?.title ?? '',
    message.notification?.body ?? '',
    platformChannelSpecifics,
    payload: 'item x',
  );
}
