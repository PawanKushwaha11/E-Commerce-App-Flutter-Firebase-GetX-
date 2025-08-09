import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:firebase_test/contriller/login.dart';
import 'package:firebase_test/res/colors/colours.dart';

import 'package:firebase_test/view/Widget/Content_us.dart';
import 'package:firebase_test/view/Widget/Order_screen.dart';
import 'package:firebase_test/view/Widget/Product_Screen.dart';
import 'package:firebase_test/view/Widget/Product_Screen_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';

class Mydrawer extends StatelessWidget {
  const Mydrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AllController allController = Get.put(AllController());
    LoginController loginController = Get.put(LoginController());

    var googleemail = loginController.storage.read("email");
    var googlename = loginController.storage.read("displayname");
    var googleimages = loginController.storage.read("photoUrl");

    return Drawer(
      child: Column(
        children: [
          SizedBox(
            height: Get.height * .04,
          ),
          Container(
            color: MyColours.purple[400],
            width: Get.width,
            height: Get.height * .3,
            child: Column(
              children: [
                SizedBox(
                  height: Get.height * .03,
                ),
                CircleAvatar(
                  radius: 50,
                  child: Center(
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: googleimages == null
                              ? Center(
                                  child: Text(
                                    googlename[0],
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 22,
                                    ),
                                  ),
                                )
                              : CachedNetworkImage(
                                  imageUrl: googleimages,
                                  placeholder: (context, url) => Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ))),
                ),
                SizedBox(
                  height: Get.height * .01,
                ),
                Center(
                  child: Text(
                    googlename,
                    style: GoogleFonts.inter(
                        color: MyColours.white, fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                ),
                Text(
                  googleemail,
                  style: GoogleFonts.inter(
                      color: MyColours.grey[300], fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ],
            ),
          ),
          SizedBox(
            height: Get.height * .03,
          ),
          Row(
            children: [
              SizedBox(
                width: Get.width * .01,
              ),
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(
                  Icons.home,
                ),
              ),
              InkWell(
                onTap: () {
                  Get.back();
                },
                child: Text(
                  'H O M E',
                  style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              )
            ],
          ),
          Row(
            children: [
              SizedBox(
                width: Get.width * .01,
              ),
              IconButton(
                onPressed: () {
                  Get.to(ProductScreen());
                },
                icon: Icon(
                  Icons.production_quantity_limits,
                ),
              ),
              InkWell(
                onTap: () {
                  Get.to(ProductScreen());
                },
                child: Text(
                  'P R O D U C T',
                  style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              )
            ],
          ),
          StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection("order").snapshots(),
              builder: (context, AsyncSnapshot snapshot) {
                return Row(
                  children: [
                    SizedBox(
                      width: Get.width * .01,
                    ),
                    IconButton(
                      onPressed: () {
                        if (snapshot.data.docs.length != 0) {
                          Get.to(OrderScreen());
                        } else {
                          Get.snackbar("Emty", "Order is Emty",
                              borderRadius: 00,
                              colorText: Colors.white,
                              backgroundColor: Colors.red);
                        }
                      },
                      icon: Icon(
                        Icons.shopping_bag,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        if (snapshot.data.docs.length != 0) {
                          Get.to(OrderScreen());
                        } else {
                          Get.snackbar("Emty", "Order is Emty",
                              borderRadius: 00,
                              colorText: Colors.white,
                              backgroundColor: Colors.red);
                        }
                      },
                      child: Text(
                        'O R D E R',
                        style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    )
                  ],
                );
              }),
          Row(
            children: [
              SizedBox(
                width: Get.width * .01,
              ),
              IconButton(
                onPressed: () {
                  Get.to(ContentUs());
                },
                icon: Icon(
                  Icons.help_center,
                ),
              ),
              InkWell(
                onTap: () {
                  Get.to(ContentUs());
                },
                child: Text(
                  'C O N T A C T    U S',
                  style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              )
            ],
          ),
          Row(
            children: [
              SizedBox(
                width: Get.width * .01,
              ),
              IconButton(
                onPressed: () {
                  loginController.signout();
                },
                icon: Icon(
                  Icons.logout,
                ),
              ),
              InkWell(
                onTap: () {
                  loginController.signout();
                },
                child: Text(
                  'L O G  O U T',
                  style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
