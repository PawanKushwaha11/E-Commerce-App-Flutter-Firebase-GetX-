import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:firebase_test/view/Widget/Detail_Screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({Key? key}) : super(key: key);

  AllController allController = Get.put(AllController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        title: Center(
          child: Container(
            width: Get.width * .7,
            height: Get.height * .06,
            child: TextFormField(
              autofocus: false,
              cursorWidth: 3,
              cursorColor: Colors.indigo,
              onChanged: (value) {
                allController.Getdata(value);
              },
              decoration: InputDecoration(
                prefixIcon: Icon(
                  CupertinoIcons.search,
                  size: 19,
                ),
                hintText: "Search hear...",
                border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 2)),
              ),
            ),
          ),
        ),
      ),
      body: Obx(() {
        return Column(
          children: [
            SizedBox(
              height: Get.height * .01,
            ),
            Expanded(
              child: allController.data1.value.isEmpty
                  ? Center(
                      child: Text(
                        "no data found",
                        style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    )
                  : ListView.builder(
                      itemCount: allController.data1.value.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Get.to(DetailScreen(
                              otimg: allController.data1.value[index]['ottimg'],
                              image: allController.data1.value[index]["podimg"],
                              name: allController.data1.value[index]["podname"],
                              Price: allController.data1.value[index]["podprice"],
                              desc: allController.data1.value[index]["poddesc"],
                              buyontap: () {
                                allController.getaddress(
                                    allController.data1.value[index]['podimg'],
                                    allController.data1.value[index]['podprice'],
                                    allController.data1.value[index]['poddesc'],
                                    allController.data1.value[index]['podname']);
                              },
                              cartontap: () {
                                allController.postcart(
                                    qty: 1,
                                    Desc: allController.data1.value[index]['poddesc'],
                                    img: allController.data1.value[index]['podimg'],
                                    price: allController.data1.value[index]['podprice'].toString(),
                                    name: allController.data1.value[index]['podname']);
                              },
                            ));
                          },
                          child: Container(
                            height: Get.height * .110,
                            child: Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                                child: ListTile(
                                  leading: CachedNetworkImage(
                                    imageUrl: allController.data1.value[index]["podimg"],
                                    width: Get.width * .2,
                                    height: Get.height * .07,
                                    placeholder: (context, url) {
                                      return Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    },
                                  ),
                                  title: Padding(
                                    padding: const EdgeInsets.only(bottom: 15),
                                    child: Text(
                                      allController.data1.value[index]["podname"],
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                  ),
                                )),
                          ),
                        );
                      }),
            ),
          ],
        );
      }),
    );
  }
}
