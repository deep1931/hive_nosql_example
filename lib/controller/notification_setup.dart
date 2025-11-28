import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tax/helper/helper.dart';

import '../helper/global.dart';
import '../modal/notifications.dart';

@pragma('vm:entry-point')
Future<void> messageHandler(RemoteMessage message) async {
  print('background message ${message.data}');
  await Firebase.initializeApp();
  showNotification(message.data);
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();
const MethodChannel platform =
MethodChannel('crossingthestreams.io/resourceResolver');

void configLocalNotification() {
  var initializationSettingsAndroid =
  const AndroidInitializationSettings('ic_wow');
  var initializationSettingsIOS = const DarwinInitializationSettings(
      defaultPresentBadge: true,
      defaultPresentSound: true,
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true);
  var initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid, iOS: initializationSettingsIOS);
  flutterLocalNotificationsPlugin.initialize(initializationSettings);
}

@pragma('vm:entry-point')
class NotificationSetup {
  late FirebaseMessaging _firebaseMessaging;

  init() async {
    _firebaseMessaging = FirebaseMessaging.instance;
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    FirebaseMessaging.onBackgroundMessage(messageHandler);

    // Handle APNS token for iOS
    if (Platform.isIOS) {
      String? apnsToken = await _firebaseMessaging.getAPNSToken();
      if (apnsToken == null) {
        print('APNS token is not available yet. Waiting for it...');
        // Wait for APNS token with a timeout (e.g., 5 seconds)
        apnsToken = await _firebaseMessaging.getAPNSToken()?.timeout(
          const Duration(seconds: 5),
          onTimeout: () {
            print('Timed out waiting for APNS token');
            return null;
          },
        );
      }
      if (apnsToken != null) {
        print('APNS token: $apnsToken');
      } else {
        print('Failed to retrieve APNS token');
        return; // Exit if APNS token is not available
      }
    }

    // Now retrieve the FCM token
    try {
      String? deviceToken = await _firebaseMessaging.getToken();
      print('device_token: $deviceToken');
      if (deviceToken != null) {
        globalDeviceToken = deviceToken;
      } else {
        print('Failed to retrieve FCM token');
      }
    } catch (e) {
      print('Error retrieving FCM token: $e');
    }

    _firebaseMessaging.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        print('Initial message: ${message.data}');
      }
    });

    setFirebase();
  }

  void setFirebase() {
    FirebaseMessaging.instance.getInitialMessage().then((value) {
      if (value != null) {
        print('Initial message: ${value.data.toString()}');
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage event) {
      print("message received: ${event.data.toString()}");
      showNotification(event.data);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print('Message clicked!');
      // Navigate as needed
      // Get.to(() => NotificationsWidget());
    });
  }
}

void showNotification(message) async {
  configLocalNotification();

  print('show message ${message["item"]}');

  Box<NotificationModel>? notifyBox;

  if (notifyBox == null) {
    try {
      final appDocumentDir = await getApplicationDocumentsDirectory();
      Hive.init(appDocumentDir.path);
      if (!Hive.isAdapterRegistered(10)) {
        Hive.registerAdapter(NotificationModelAdapter());
      }

      if (!Hive.isBoxOpen(NOTIFICATION_DB)) {
        await Hive.openBox<NotificationModel>(NOTIFICATION_DB);
      }
      notifyBox = Hive.box<NotificationModel>(NOTIFICATION_DB);
    } catch (e) {
      print('Error initializing Hive: $e');
      final appDocumentDir = await getApplicationDocumentsDirectory();
      Hive.init(appDocumentDir.path);

      if (!Hive.isAdapterRegistered(10)) {
        Hive.registerAdapter(NotificationModelAdapter());
      }

      if (!Hive.isBoxOpen(NOTIFICATION_DB)) {
        await Hive.openBox<NotificationModel>(NOTIFICATION_DB);
      }
      notifyBox = Hive.box<NotificationModel>(NOTIFICATION_DB);
    }
  }

  if (Platform.isIOS) {
    await notifyBox.add(NotificationModel(
        data: Map<String, dynamic>.from(message),
        stamp: MyDateUtils.getCurrentDateTime(
            dateTime: DateTime.now(), dateType: DateType.DATE_TIME_AM_SLASH)));
  } else {
    await notifyBox.add(NotificationModel(
        data: Map<String, dynamic>.from(message),
        stamp: MyDateUtils.getCurrentDateTime(
            dateTime: DateTime.now(), dateType: DateType.DATETIME24)));
  }

  print('Notification body: $message');

  final body = json.decode(message['item'])['item'];

  const AndroidNotificationDetails androidNotificationDetails =
  AndroidNotificationDetails('94636', PACKAGE_NAME,
      channelDescription: 'Stonex',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker');
  const DarwinNotificationDetails darwinNotificationDetails =
  DarwinNotificationDetails(
    categoryIdentifier: PACKAGE_NAME,
  );
  final NotificationDetails notificationDetails = NotificationDetails(
    android: androidNotificationDetails,
    iOS: darwinNotificationDetails,
  );

  await flutterLocalNotificationsPlugin.show(
    Random().nextInt(1000),
    body['title'],
    body['status'],
    notificationDetails,
  );
}