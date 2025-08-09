import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:firebase_test/view/Home_Page.dart';

import 'package:firebase_test/view/Widget/Cart_Screen.dart';
import 'package:firebase_test/view/Widget/Product_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({Key? key}) : super(key: key);

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  @override
  Widget build(BuildContext context) {
    AllController allController = Get.put(AllController());
    List Screen = [
      HomePage(),
      ProductScreen(),
      CartScreen(),
    ];
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        color: Colors.black,
        backgroundColor: Colors.white,
        items: [
          Icon(
            Icons.home,
            color: Colors.white,
          ),
          Icon(
            Icons.production_quantity_limits,
            color: Colors.white,
          ),
          Icon(
            Icons.shopping_cart,
            color: Colors.white,
          ),
        ],
        index: allController.index.value,
        onTap: (val) {
          setState(() {
            allController.index.value = val;
          });
        },
      ),
      body: Screen[allController.index.value],
    );
  }
}
