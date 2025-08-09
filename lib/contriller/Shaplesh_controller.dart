import 'dart:async';
import 'package:firebase_test/view/Home_Page.dart';
import 'package:firebase_test/view/Widget/Bottom_Bar.dart';
import 'package:firebase_test/view/auth/Login_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ShapleshController extends GetxController {
  weait() async {
    Future.delayed(Duration(seconds: 3), () {
      check();
    });
  }

  check() {
    final storage = GetStorage();
    var checkid = storage.read("id");
    if (checkid == null) {
      Get.offAll(SignInScreen());
    } else {
      Get.offAll(() => BottomBar());
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    weait();
  }
}
