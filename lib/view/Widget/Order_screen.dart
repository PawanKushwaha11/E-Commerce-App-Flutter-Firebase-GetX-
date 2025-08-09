import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../res/colors/colours.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    AllController allController = Get.find<AllController>();
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        backgroundColor: Colors.white,
        leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(Icons.arrow_back_ios)),
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Order"),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('order').snapshots(),
        builder: (context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.data != null) {
            return ListView.builder(
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  var orderdata = snapshot.data!.docs[index];

                  return Column(
                    children: [
                      SizedBox(
                        height: Get.height * .01,
                      ),
                      InkWell(
                        onTap: () {},
                        child: Container(
                            height: Get.height * .250,
                            child: Card(
                              elevation: 2,
                              color: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                              child: Column(
                                children: [
                                  Container(
                                    width: Get.width,
                                    height: Get.height * .1,
                                    child: ListTile(
                                      leading: CachedNetworkImage(
                                        imageUrl: orderdata['img'],
                                        width: Get.width * .260,
                                        height: Get.height * .140,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) {
                                          return Center(
                                            child: CircularProgressIndicator(),
                                          );
                                        },
                                      ),
                                      title: Text(
                                        orderdata["name"],
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      subtitle: Text(
                                        "₹${orderdata["price"]}",
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: Get.height * .05,
                                  ),
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: Get.width * .08,
                                      ),
                                      Text(
                                        orderdata['panding'],
                                        style: GoogleFonts.inter(
                                            fontWeight: FontWeight.bold, color: Colors.red),
                                      ),
                                      SizedBox(
                                        width: Get.width * .1,
                                      ),
                                      orderdata['panding'] == "Cenciled"
                                          ? Container()
                                          : InkWell(
                                              onTap: () {
                                                if (orderdata['panding'] != "Cenciled") {
                                                  Get.defaultDialog(
                                                      title: "Cencil",
                                                      radius: 00,
                                                      content: Column(
                                                        children: [
                                                          Text(
                                                            "You want cencil this order",
                                                            style: GoogleFonts.inter(
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: Get.height * .01,
                                                          ),
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment.end,
                                                            children: [
                                                              TextButton(
                                                                onPressed: () {
                                                                  Get.back();
                                                                },
                                                                child: Text("no",
                                                                    style: GoogleFonts.inter(
                                                                      fontWeight: FontWeight.bold,
                                                                      fontSize: 17,
                                                                    )),
                                                              ),
                                                              TextButton(
                                                                onPressed: () {
                                                                  allController
                                                                      .cencil(orderdata.id);
                                                                },
                                                                child: Text(
                                                                  "yes",
                                                                  style: GoogleFonts.inter(
                                                                    fontWeight: FontWeight.bold,
                                                                    fontSize: 17,
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: Get.width * .07,
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ));
                                                } else {
                                                  Get.snackbar(
                                                      "Cenciled", "This order allrady cenciled");
                                                }
                                              },
                                              child: Padding(
                                                padding: const EdgeInsets.only(left: 80),
                                                child: Container(
                                                  width: Get.width * .290,
                                                  height: Get.height * .07,
                                                  decoration: BoxDecoration(
                                                      border: Border.all(
                                                    width: 1,
                                                    color: MyColours.grey.shade200,
                                                  )),
                                                  child: Row(
                                                    children: [
                                                      SizedBox(
                                                        width: Get.width * .02,
                                                      ),
                                                      Center(child: Icon(CupertinoIcons.stop_fill)),
                                                      SizedBox(
                                                        width: 5,
                                                      ),
                                                      Center(
                                                          child: Text(
                                                        "Cencil",
                                                        style: GoogleFonts.inter(
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 16),
                                                      )),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                    ],
                                  ),
                                ],
                              ),
                            )),
                      ),
                    ],
                  );
                });
          }
          return Container();
        },
      ),
    );
  }
}
