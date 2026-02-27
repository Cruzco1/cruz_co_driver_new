import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
// import 'package:truck_dropp/Utils/app_imports/app_imports.dart';
// import 'package:truck_dropp/app_modules/dashboard/view/order_screen/Controller/order_details_controller.dart';

// create an instance
// FirebaseMessaging messaging = FirebaseMessaging.instance;
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../../utils/app_imports/app_imports.dart';

FlutterLocalNotificationsPlugin fltNotification =
    FlutterLocalNotificationsPlugin();
FlutterLocalNotificationsPlugin rideNotification =
    FlutterLocalNotificationsPlugin();
// OrderDetailsController orderDetailsController = Get.isRegistered()
//     ? Get.find<OrderDetailsController>()
//     : Get.put(OrderDetailsController());
bool isGeneral = false;
String latestNotification = '';
int id = 0;

// 🔄 Language getter (simulate localization class)
String getLocalizedText(Map? bodyMultilang, String fallback) {
  final lang =
      GetStorage().read('langCountry')?.toString().toUpperCase() ?? 'US';
  if (lang == 'FR' &&
      bodyMultilang?['fr'] != null &&
      bodyMultilang!['fr'].toString().isNotEmpty) {
    return bodyMultilang['fr'];
  }
  return bodyMultilang?['en'] ?? fallback;
}

String getLocalizedTitleText(Map? titleMultiLang, String fallback) {
  final lang =
      GetStorage().read('langCountry')?.toString().toUpperCase() ?? 'US';
  if (lang == 'FR' &&
      titleMultiLang?['fr'] != null &&
      titleMultiLang!['fr'].toString().isNotEmpty) {
    return titleMultiLang['fr'];
  }
  return titleMultiLang?['en'] ?? fallback;
}
// 📲 iOS/Android Initialization
const androidDetails = AndroidNotificationDetails(
  '54321',
  'normal_notification',
  enableVibration: true,
  enableLights: true,
  importance: Importance.high,
  playSound: true,
  priority: Priority.high,
  visibility: NotificationVisibility.public,
);

const iosDetails = DarwinNotificationDetails(
  presentAlert: true,
  presentBadge: true,
  presentSound: true,
);

const generalNotificationDetails =
    NotificationDetails(android: androidDetails, iOS: iosDetails);

final androiInit = AndroidInitializationSettings('@mipmap/ic_launcher');
final iosInit = DarwinInitializationSettings(
  defaultPresentAlert: true,
  defaultPresentBadge: true,
  defaultPresentSound: true,
);
final initSetting = InitializationSettings(android: androiInit, iOS: iosInit);

// ✅ Background tap handler
void notificationTapBackground(NotificationResponse notificationResponse) {
  isGeneral = true;
  debugPrint(
      '🔔 Notification tapped in background: ${notificationResponse.payload}');
}

// ✅ Firebase Messaging Background Handler
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('📦 Background FCM received with data: ${message.data}');
  RemoteNotification? notification = message.notification;

  if (notification != null) {
    if (message.data['push_type'].toString() == 'general') {
      latestNotification = message.data['message'];
      if (message.data['image'].toString().isNotEmpty) {
        await _showBigPictureNotificationURLGeneral(message.data);
      } else {
        await _showGeneralNotification(message.data);
      }
    } else {
      await _showRideNotification(message);
    }
  }
}

// ✅ Initialize Messaging
Future<void> initMessaging() async {
  await FirebaseMessaging.instance.requestPermission();
  await fltNotification.initialize(initSetting);

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  FirebaseMessaging.instance.getInitialMessage().then((message) {
    if (message != null && message.data['push_type'] == 'general') {
      latestNotification = message.data['message'];
      isGeneral = true;
    }
  });

  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    debugPrint('📥 Foreground FCM received: ${message.data}');
    RemoteNotification? notification = message.notification;

    if (notification != null) {
      debugPrint(
          '💬 Notification in foreground: title=${notification.title}, body=${notification.body}');
      if (message.data['push_type'].toString() == 'general') {
        latestNotification = message.data['message'];
        if (message.data['image'].toString().isNotEmpty) {
          await _showBigPictureNotificationURLGeneral(message.data);
        } else {
          await _showGeneralNotification(message.data);
        }
      } else {
        await _showRideNotification(message);

        if (message.data.containsKey('restaurant_id') &&
            message.data.containsKey('order_id')) {
          String restId = message.data['restaurant_id'].toString();
          String orderId = message.data['order_id'].toString();

          if (Get.context != null) {
            // orderDetailsController.getFoodOrderDetails(
            //   Get.context!,
            //   restId: restId,
            //   orderNumber: orderId,
            // );
          } else {
            debugPrint('⚠️ Context is null, cannot call getFoodOrderDetails');
          }
        }
      }
    }
  });

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    debugPrint('📲 Notification opened: ${message.data}');
    if (message.data['push_type'].toString() == 'general') {
      latestNotification = message.data['message'];
      isGeneral = true;
    }
  });

  String? token = await FirebaseMessaging.instance.getToken();
  debugPrint('📱 FCM Token: $token');
}

// ✅ File Downloader
Future<String> _downloadAndSaveFile(String url, String fileName) async {
  final directory = await getApplicationDocumentsDirectory();
  final filePath = '${directory.path}/$fileName';
  final response = await http.get(Uri.parse(url));
  final file = File(filePath);
  await file.writeAsBytes(response.bodyBytes);
  return filePath;
}

Future<Uint8List> _getByteArrayFromUrl(String url) async {
  final response = await http.get(Uri.parse(url));
  return response.bodyBytes;
}

// ✅ Big Picture Notification
Future<void> _showBigPictureNotificationURLGeneral(
    Map<String, dynamic> message) async {
  debugPrint('🖼️ Showing image notification: $message');
  String title = getLocalizedTitleText(message['title_multilang'],'Notification') ;
  String body =
      getLocalizedText(message['body_multilang'], message['message'] ?? '');

  if (GetPlatform.isAndroid) {
    final bigPicture =
        ByteArrayAndroidBitmap(await _getByteArrayFromUrl(message['image']));
    final bigPictureStyleInformation = BigPictureStyleInformation(bigPicture);

    final androidNotificationDetails = AndroidNotificationDetails(
      'notification_1',
      'general image notification',
      channelDescription: 'general notification with image',
      styleInformation: bigPictureStyleInformation,
      enableVibration: true,
      enableLights: true,
      importance: Importance.high,
      playSound: true,
      priority: Priority.high,
      visibility: NotificationVisibility.public,
    );

    await fltNotification.initialize(initSetting,
        onDidReceiveNotificationResponse: notificationTapBackground,
        onDidReceiveBackgroundNotificationResponse: notificationTapBackground);

    await fltNotification.show(id++, title, body,
        NotificationDetails(android: androidNotificationDetails));
  } else {
    final filePath =
        await _downloadAndSaveFile(message['image'], 'bigPicture.jpg');
    final iosNotificationDetails = DarwinNotificationDetails(
      attachments: [DarwinNotificationAttachment(filePath)],
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    await fltNotification.initialize(initSetting,
        onDidReceiveNotificationResponse: notificationTapBackground,
        onDidReceiveBackgroundNotificationResponse: notificationTapBackground);

    await fltNotification.show(
        id++, title, body, NotificationDetails(iOS: iosNotificationDetails));
  }
}

// ✅ Text-only Notification
Future<void> _showGeneralNotification(Map<String, dynamic> message) async {
  debugPrint('🔔 Showing general text notification: $message');
  String title = getLocalizedTitleText(message['title_multilang'],'Notification') ;
  String body =
      getLocalizedText(message['body_multilang'], message['message'] ?? '');

  await fltNotification.initialize(initSetting,
      onDidReceiveNotificationResponse: notificationTapBackground,
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground);

  await fltNotification.show(id++, title, body, generalNotificationDetails);
}

Future<void> _showRideNotification(RemoteMessage message) async {
  final data = message.data;
  final notification = message.notification;

  debugPrint(
      '🚗 Showing ride notification: title=${notification?.title}, body=${notification?.body}');

  // Extract localized body using body_multilang
  final String body = getLocalizedText(
    data['body_multilang'] != null
        ? Map<String, dynamic>.from(data['body_multilang'] is String
            ? jsonDecode(data['body_multilang'])
            : data['body_multilang'])
        : null,
    notification?.body ?? '',
  );

  // final String title = notification?.title ?? 'Ride';
  final String title = getLocalizedTitleText(
    data['title_multilang'] != null
        ? Map<String, dynamic>.from(data['title_multilang'] is String
        ? jsonDecode(data['title_multilang'])
        : data['title_multilang'])
        : null,
    notification?.title ?? '',
  );
  await rideNotification.initialize(initSetting);
  await rideNotification.show(
    id++,
    title,
    body,
    generalNotificationDetails,
  );
}
