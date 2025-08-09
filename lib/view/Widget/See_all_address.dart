import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SeeAllAddress extends StatelessWidget {
  const SeeAllAddress({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AllController allController = Get.put(AllController());
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                allController.openpopup();
              },
              icon: Icon(CupertinoIcons.create)),
          SizedBox(
            width: 10,
          )
        ],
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
        stream: FirebaseFirestore.instance.collection('Address').snapshots(),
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
                  var Address = snapshot.data!.docs[index];

                  return InkWell(
                    onTap: () {
                      Navigator.pop(context, Address);
                    },
                    child: Container(
                      width: Get.width,
                      height: Get.height * .260,
                      child: Card(
                        child: Column(
                          children: [
                            SizedBox(
                              height: Get.height * .01,
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: Get.width * .03,
                                ),
                                Text(
                                  Address['Name'],
                                  style:
                                      GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 18),
                                )
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: ListTile(
                                    title: Text(
                                      Address['num'],
                                      style: GoogleFonts.inter(
                                          fontSize: 15, fontWeight: FontWeight.bold),
                                    ),
                                    trailing: InkWell(
                                      onTap: () {
                                        allController.di
                                            .collection("Address")
                                            .doc(Address.id)
                                            .delete();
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
                                            "Delete",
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
                            Row(
                              children: [
                                Expanded(
                                  child: ListTile(
                                    title: Text(
                                      Address['address'],
                                      style: GoogleFonts.inter(
                                          fontSize: 15, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: Get.width * .03,
                                ),
                                Text(
                                  Address['pincoad'],
                                  style:
                                      GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 18),
                                ),
                              ],
                            )
                          ],
                        ),
                        elevation: 3,
                      ),
                    ),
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
    );
  }
}
