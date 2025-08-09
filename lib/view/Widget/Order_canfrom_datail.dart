import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:firebase_test/view/Widget/Payment.dart';
import 'package:firebase_test/view/Widget/See_all_address.dart';
import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';

class OrderCanfromDatail extends StatefulWidget {
  final String odimage;
  final String odname;
  final String odPrice;
  final String oddesc;

  const OrderCanfromDatail(
      {Key? key,
      required this.odimage,
      required this.odname,
      required this.odPrice,
      required this.oddesc})
      : super(key: key);

  @override
  State<OrderCanfromDatail> createState() => _OrderCanfromDatailState();
}

class _OrderCanfromDatailState extends State<OrderCanfromDatail> {
  @override
  Widget build(BuildContext context) {
    AllController allController = Get.put(AllController());
    var name = GetStorage().read("name");
    var num = GetStorage().read("num");
    var pin = GetStorage().read("pincoad");
    var address = GetStorage().read("address");

    return Scaffold(
        appBar: AppBar(
          elevation: 2,
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.arrow_back_ios)),
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Review"),
          ),
        ),
        body: SingleChildScrollView(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection("Address").snapshots(),
            builder: (context, AsyncSnapshot snapshot) {
              return Column(
                children: [
                  Container(
                    height: Get.height * .07,
                    width: Get.width,
                    child: Center(
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width * .225,
                          ),
                          Container(
                            height: 17,
                            width: 17,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(width: 1, color: Colors.purple.shade400)),
                            child: Center(
                              child: Text(
                                "1",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                    color: Colors.purple.shade400),
                              ),
                            ),
                          ),
                          Container(
                            width: Get.width * .440,
                            height: 2,
                            color: Colors.grey.shade400,
                          ),
                          Container(
                            height: 17,
                            width: 17,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(width: 1, color: Colors.grey.shade50)),
                            child: Center(
                              child: Text(
                                "2",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(),
                  Container(
                    width: Get.width,
                    height: Get.height * .1,
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: CachedNetworkImage(
                          imageUrl: widget.odimage,
                          width: Get.width * .2,
                          height: Get.height * .1,
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high,
                          placeholder: (context, url) {
                            return Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                        ),
                      ),
                      title: Text(
                        widget.odname,
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "₹${widget.odPrice}",
                        style: GoogleFonts.inter(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  Divider(),
                  Row(
                    children: [
                      Expanded(
                        child: Center(
                          child: ListTile(
                            leading: Text(
                              "Sold by: ${widget.odname}",
                              style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            trailing: Text(
                              "Free Delivery",
                              style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: Get.width,
                    height: 3,
                    color: Colors.grey.shade400,
                  ),
                  name == null
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 100),
                          child: InkWell(
                            onTap: () async {
                              var Address = await Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => SeeAllAddress()));
                              print("address $Address");
                              GetStorage().remove(
                                "name",
                              );
                              GetStorage().remove(
                                "num",
                              );
                              GetStorage().remove(
                                "pincoad",
                              );
                              GetStorage().remove(
                                "address",
                              );
                              GetStorage().write("name", Address['Name']);
                              GetStorage().write("num", Address['num']);
                              GetStorage().write("pincoad", Address['pincoad']);
                              GetStorage().write("address", Address['address']);
                              setState(() {});
                              Get.snackbar("Select", "This Address Salected");
                            },
                            child: Container(
                              width: Get.width * .3,
                              height: Get.height * .06,
                              decoration: BoxDecoration(
                                color: Colors.purple.shade400,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: Text(
                                  "Create",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontSize: 18),
                                ),
                              ),
                            ),
                          ),
                        )
                      : Column(
                          children: [
                            Container(
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {},
                                        icon: Icon(CupertinoIcons.car_detailed),
                                      ),
                                      Text(
                                        "Address :",
                                        style: GoogleFonts.inter(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    ],
                                  ),
                                  Container(
                                    width: Get.width,
                                    height: Get.height * .07,
                                    child: ListTile(
                                      title: Text(
                                        name ?? "",
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.inter(
                                            fontSize: 15, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ListTile(
                                          title: Text(
                                            num ?? "",
                                            style: GoogleFonts.inter(
                                                fontSize: 15, fontWeight: FontWeight.bold),
                                          ),
                                          trailing: InkWell(
                                            onTap: () async {
                                              var Address = await Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) => SeeAllAddress()));
                                              print("address $Address");
                                              GetStorage().remove(
                                                "name",
                                              );
                                              GetStorage().remove(
                                                "num",
                                              );
                                              GetStorage().remove(
                                                "pincoad",
                                              );
                                              GetStorage().remove(
                                                "address",
                                              );
                                              GetStorage().write("name", Address['Name']);
                                              GetStorage().write("num", Address['num']);
                                              GetStorage().write("pincoad", Address['pincoad']);
                                              GetStorage().write("address", Address['address']);
                                              setState(() {});
                                              Get.snackbar("Select", "This Address Salected");
                                            },
                                            child: Container(
                                              width: Get.width * .3,
                                              height: Get.height * .06,
                                              decoration: BoxDecoration(
                                                color: Colors.purple.shade400,
                                                borderRadius: BorderRadius.circular(5),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "See All",
                                                  style: GoogleFonts.inter(
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.white,
                                                      fontSize: 18),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    width: Get.width,
                                    height: Get.height * .05,
                                    child: ListTile(
                                      title: Text(
                                        pin ?? "",
                                        style: GoogleFonts.inter(
                                            fontSize: 15, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: Get.width,
                                    height: Get.height * .05,
                                    child: ListTile(
                                      title: Text(
                                        address ?? "",
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.inter(
                                            fontSize: 15, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: Get.height * .02,
                                  ),
                                  Container(
                                    width: Get.width,
                                    height: 3,
                                    color: Colors.grey.shade400,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                  SizedBox(
                    height: Get.height * .2,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {
                          allController.isgopayment.value = true;
                          Get.to(Payment());
                        },
                        child: Container(
                          width: Get.width * .4,
                          color: Colors.purple.shade400,
                          height: Get.height * .07,
                          child: Center(
                            child: Text(
                              "Payment",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: Get.width * .07,
                      ),
                    ],
                  )
                ],
              );
            },
          ),
        ));
  }
}
