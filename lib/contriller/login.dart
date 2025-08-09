import 'package:firebase_test/view/Widget/Bottom_Bar.dart';
import 'package:firebase_test/view/auth/Login_Screen.dart';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_storage/get_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../view/Home_Page.dart';

class LoginController extends GetxController {
  final storage = GetStorage();
  var userdeatil = '';
  String varifycationId = "";
  RxList getdata = [].obs;
  bool isload = false;
  var GetPhonenumber = TextEditingController();
  var Getrealotp = TextEditingController();

  final GoogleSignIn googleSignIn = GoogleSignIn();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Singinwithgoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        return null;
      }

      print(googleUser.displayName);
      print(googleUser.email);
      print(googleUser.photoUrl);
      print(googleUser.id);

      storage.write("displayname", googleUser.displayName);
      storage.write("email", googleUser.email);
      storage.write("photoUrl", googleUser.photoUrl);
      storage.write("id", googleUser.id);

      Get.to(BottomBar());
    } catch (e) {
      print(e);
      return null;
    }
  }

  signout() {
    googleSignIn.signOut();
    _auth.signOut();
    final storage = GetStorage();
    storage.remove("id");
    Get.offAll(SignInScreen());
  }
}
