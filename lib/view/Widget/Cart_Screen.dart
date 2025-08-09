import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:firebase_test/contriller/login.dart';
import 'package:firebase_test/res/colors/colours.dart';
import 'package:firebase_test/view/Home_Page.dart';
import 'package:firebase_test/view/Widget/Bottom_Bar.dart';
import 'package:firebase_test/view/Widget/Detail_Screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  RxDouble totle = 0.0.obs;
  double totle1 = 0;

  LoginController loginController = Get.put(LoginController());
  AllController allController = Get.put(AllController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        centerTitle: true,
        title: Text(
          "Cart",
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('Cart').snapshots(),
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
                  var cartdata = snapshot.data!.docs[index];
                  if (index == 0) {
                    totle1 = 0;
                  }

                  totle1 = double.parse(cartdata['totlep'].toString()) + totle1;

                  if (snapshot.data!.docs.length == (index + 1)) {
                    Future.delayed(Duration(microseconds: 200), () {
                      totle.value = totle1;
                    });
                  }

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
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                              child: Column(
                                children: [
                                  Container(
                                    width: Get.width,
                                    height: Get.height * .1,
                                    child: ListTile(
                                      leading: CachedNetworkImage(
                                        imageUrl: cartdata['Image'],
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
                                        cartdata["Name"],
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      subtitle: Text(
                                        "₹${cartdata["price"]}",
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: Get.height * .02,
                                  ),
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: Get.width * .04,
                                      ),
                                      InkWell(
                                        onTap: () async {
                                          print((double.parse(cartdata['qty'].toString()) + 1));
                                          await allController.di
                                              .collection("Cart")
                                              .doc(cartdata.id)
                                              .update({
                                            "qty": cartdata['qty'] + 1,
                                            "totlep":
                                                ((double.parse(cartdata['qty'].toString()) + 1) *
                                                    double.parse(cartdata['price']))
                                          });
                                          print((double.parse(cartdata['qty'].toString()) + 1));
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(5),
                                              color: Colors.purple.shade400),
                                          width: Get.width * .1,
                                          height: Get.height * .0330,
                                          child: Center(
                                            child: Icon(
                                              Icons.add,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: Get.width * .02,
                                      ),
                                      Text(
                                        cartdata['qty'].toString(),
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 17,
                                        ),
                                      ),
                                      SizedBox(
                                        width: Get.width * .02,
                                      ),
                                      InkWell(
                                        onTap: () async {
                                          if (cartdata['qty'] > 1) {
                                            await allController.di
                                                .collection("Cart")
                                                .doc(cartdata.id)
                                                .update({
                                              "qty": cartdata['qty'] - 1,
                                              "totlep":
                                                  ((double.parse(cartdata['qty'].toString()) - 1) *
                                                      double.parse(cartdata['price']))
                                            });
                                          }
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(5),
                                              color: Colors.purple.shade400),
                                          width: Get.width * .1,
                                          height: Get.height * .0330,
                                          child: Center(
                                            child: Icon(
                                              CupertinoIcons.minus,
                                            ),
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          if (snapshot.data.docs.length == 1) {
                                            Get.to(BottomBar());
                                          }
                                          allController.di
                                              .collection("Cart")
                                              .doc(cartdata.id)
                                              .delete();

                                          Get.snackbar(
                                              borderRadius: 00,
                                              backgroundColor: Colors.purple.shade400,
                                              "Delete",
                                              "Deleted your product from cart");
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 120),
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
                                                Center(child: Icon(Icons.delete)),
                                                Center(child: Text("Remove")),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            )),
                      ),
                    ],
                  );
                });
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
      bottomNavigationBar: Container(
          decoration: BoxDecoration(
              color: MyColours.purple.shade400,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10))),
          width: Get.width,
          height: Get.height * .1,
          child: ListTile(
            title: Text(
              "Total Price",
              style:
                  GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
            ),
            subtitle: Obx(() {
              return Text(
                totle.value.toString(),
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
              );
            }),

          )),
    );
  }
}
