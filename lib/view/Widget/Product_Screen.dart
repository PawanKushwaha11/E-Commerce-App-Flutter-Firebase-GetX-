import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:firebase_test/view/Widget/Product_Screen_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AllController allController = Get.find<AllController>();
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(),
        body: SingleChildScrollView(
          child: Column(
            children: [
              ProductScreenWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
