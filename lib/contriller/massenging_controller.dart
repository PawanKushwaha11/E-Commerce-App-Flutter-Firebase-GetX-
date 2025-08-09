import 'package:app_settings/app_settings.dart';
import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class MassengingController extends GetxController {
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  reqrestapi() async {
    NotificationSettings settings = await firebaseMessaging.requestPermission(
      announcement: true,
      alert: true,
      provisional: true,
      sound: true,
      carPlay: true,
      criticalAlert: true,
      badge: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("ok");
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      print("provisnal");
    } else {
      print("wrong");
      Future.delayed(Duration(seconds: 3), () {
        AppSettings.openAppSettings(type: AppSettingsType.notification);
      });
    }
  }

  gettoken() async {
    String? token = await firebaseMessaging.getToken();
    print("${token!}");
    return token;
  }

  @override
  void onInit() {
    reqrestapi();
    FirebaseMessaging.onMessage.listen((message) {
      print(message.notification!.title.toString());
      print(message.notification!.body.toString());
    });
    gettoken();
    super.onInit();
  }
}
