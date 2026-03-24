import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseMessagingService {
  static final FirebaseMessaging _messaging =
      FirebaseMessaging.instance;

  static Future<String?> init() async {
    await _messaging.requestPermission();

    String? token = await _messaging.getToken();
    print("FCM TOKEN: $token");

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Foreground Message: ${message.notification?.title}");
    });

    return token;
  }
}