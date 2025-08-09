import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:firebase_test/contriller/login.dart';
import 'package:firebase_test/res/colors/colours.dart';
import 'package:firebase_test/view/Widget/Cart_Screen.dart';
import 'package:firebase_test/view/Widget/HeadingWidget.dart';
import 'package:firebase_test/view/Widget/Product_Screen_widget.dart';
import 'package:firebase_test/view/Widget/Search_Screen.dart';
import 'package:firebase_test/view/Widget/Trand_Screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_test/view/Widget/MyDrawer.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'Widget/Product_Screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AllController allController = Get.put(AllController());
    var scaffoldkey = GlobalKey<ScaffoldState>();
    LoginController loginController = Get.put(LoginController());
    var googlename = loginController.storage.read("displayname");

    var googleimages = loginController.storage.read("photoUrl");
    return WillPopScope(
      onWillPop: () async {
        Get.back();
        Get.back();
        Get.back();
        return true;
      },
      child: Scaffold(
          key: scaffoldkey,
          appBar: AppBar(
            actions: [
              IconButton(
                  onPressed: () {
                    Get.offAll(SearchScreen());
                  },
                  icon: Icon(CupertinoIcons.search)),
              SizedBox(
                width: Get.width * .02,
              ),
              Stack(children: [
                Icon(
                  Icons.shopping_bag,
                  size: 28,
                ),
                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance.collection('Cart').snapshots(),
                  builder: (context, AsyncSnapshot snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (snapshot.data != null) {
                      return Padding(
                        padding: const EdgeInsets.only(
                          left: 17,
                        ),
                        child: InkWell(
                          onTap: () {
                            if (snapshot.data.docs.length != 0) {
                              Get.to(CartScreen());
                            } else {
                              Get.snackbar("Emty", "Cart is Emty",
                                  borderRadius: 00, backgroundColor: Colors.purple.shade400);
                            }
                          },
                          child: Container(
                            height: Get.height * .03,
                            width: Get.width * .04,
                            decoration: BoxDecoration(
                                color: Colors.purple.shade400,
                                borderRadius: BorderRadius.circular(30)),
                            child: Center(
                              child: Text(
                                snapshot.data.docs.length.toString(),
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      );
                    } else {
                      return Center(
                        child: Text(
                          "NO Data to Show",
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      );
                    }
                  },
                ),
              ]),
              SizedBox(
                width: 10,
              )
            ],
            leading: Row(
              children: [
                SizedBox(
                  width: Get.width * .04,
                ),
                InkWell(
                  onTap: () {
                    scaffoldkey.currentState!.openDrawer();
                  },
                  child: CircleAvatar(
                    radius: Get.height * .02,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: googleimages == null
                          ? Text(
                              googlename[0],
                            )
                          : Image.network(googleimages),
                    ),
                  ),
                ),
              ],
            ),
            centerTitle: true,
            title: Text(
              "Meelance",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          drawer: Mydrawer(),
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: Get.height * .02,
                ),
                Headingwidget(
                  title: "Tranding",
                  desc: "According to trand products",
                  ontap: () {
                    Get.to(TrandScreen());
                  },
                ),
                SizedBox(
                  height: Get.height * .02,
                ),
                Container(
                  width: Get.width,
                  height: Get.height * .2,
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance.collection('bannerdata').snapshots(),
                    builder: (context, AsyncSnapshot snapshot) {
                      if (snapshot.data != null) {
                        return CarouselSlider.builder(
                            carouselController: CarouselSliderController(),
                            itemCount: snapshot.data!.docs.length,
                            itemBuilder: (context, index, idx) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: CachedNetworkImage(
                                  imageUrl: snapshot.data!.docs[index]['image'],
                                  width: Get.width * .9,
                                  height: Get.height * .2,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                              );
                            },
                            options: CarouselOptions(
                              autoPlay: true,
                              enlargeCenterPage: true,
                            ));
                      } else if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      } else {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                    },
                  ),
                ),
                SizedBox(
                  height: Get.height * .03,
                ),
                Headingwidget(
                  title: "Produt",
                  desc: "According to your budget",
                  ontap: () {
                    Get.to(ProductScreen());
                  },
                ),
                SizedBox(
                  height: Get.height * .04,
                ),
                ProductScreenWidget(),
              ],
            ),
          )),
    );
  }
}
