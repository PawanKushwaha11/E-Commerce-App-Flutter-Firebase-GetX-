import 'dart:ffi';

import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class Payment extends StatelessWidget {
  const Payment({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var heigth = Get.height;
    var weight = Get.width;
    AllController allController = Get.put(AllController());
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
          child: Text("Payment"),
        ),
      ),
      body: Column(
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
                        color: allController.isgopayment == true
                            ? Colors.purple.shade400
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 1, color: Colors.purple.shade400)),
                    child: Center(
                      child: allController.isgopayment.value == true
                          ? Icon(
                              Icons.check,
                              size: 15,
                              color: Colors.white,
                            )
                          : Text(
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
                    color: allController.isgopayment.value == true
                        ? Colors.purple.shade400
                        : Colors.grey.shade400,
                  ),
                  Container(
                    height: 17,
                    width: 17,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          width: 1,
                          color: allController.isgopayment.value == true
                              ? Colors.purple.shade400
                              : Colors.black,
                        )),
                    child: Center(
                      child: Text(
                        "2",
                        style: GoogleFonts.inter(
                          color: allController.isgopayment.value == true
                              ? Colors.purple.shade400
                              : Colors.black,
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
          SizedBox(
            height: heigth * .04,
          ),
          Center(
            child: InkWell(
              onTap: () {
                allController.cashondilevy();
              },
              child: Container(
                height: heigth * .1,
                width: weight * .8,
                child: Center(
                  child: Text(
                    "Chas on Dilevery",
                    style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: heigth * .02,
          ),
          Center(
            child: InkWell(
              onTap: () {
                allController.onpay();
              },
              child: Container(
                height: heigth * .1,
                width: weight * .8,
                child: Center(
                  child: Text(
                    "Online Paynemt ",
                    style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
