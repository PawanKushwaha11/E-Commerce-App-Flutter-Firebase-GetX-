import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_test/contriller/Shaplesh_controller.dart';
import 'package:firebase_test/contriller/massenging_controller.dart';
import 'package:firebase_test/res/colors/colours.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ShapleshScreen extends StatelessWidget {
  const ShapleshScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    FirebaseAuth _auth = FirebaseAuth.instance;
    ShapleshController shapleshController = Get.put(ShapleshController());
    MassengingController massengingController = Get.put(MassengingController());
    final height = Get.height;
    final width = Get.width;
    return Scaffold(
      backgroundColor: MyColours.purple[400],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              "assets/images/img.png",
              width: width * .5,
              height: height * .5,
            ),
          )
        ],
      ),
    );
  }
}
