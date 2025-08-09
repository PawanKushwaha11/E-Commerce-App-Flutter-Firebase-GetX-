import 'package:firebase_test/contriller/login.dart';
import 'package:firebase_test/res/colors/colours.dart';
import 'package:firebase_test/view/Widget/LoginButton.dart';

import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class SignInScreen extends StatefulWidget {
  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final height = Get.height;
  final width = Get.width;

  LoginController loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Container(
              width: width,
              color: MyColours.purple[400],
              height: height * .7,
              child: Column(
                children: [
                  SizedBox(
                    height: height * .06,
                  ),
                  Center(
                    child: Text(
                      "Meelance",
                      style: TextStyle(
                          color: MyColours.white, fontWeight: FontWeight.bold, fontSize: 19),
                    ),
                  ),
                  SizedBox(
                    height: Get.height * .08,
                  ),
                  Center(
                    child: Image.asset(
                      "assets/images/img.png",
                      width: width * .5,
                      height: height * .5,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: height * .1,
            ),
            Loginbutton(
              ontap: () {
                loginController.Singinwithgoogle();
              },
              image: "assets/images/google_1.png",
            ),
            SizedBox(
              height: height * .05,
            ),
          ],
        ),
      ),
      onWillPop: () async {
        Get.back();
        Get.back();
        Get.back();
        return true;
      },
    );
  }
}
