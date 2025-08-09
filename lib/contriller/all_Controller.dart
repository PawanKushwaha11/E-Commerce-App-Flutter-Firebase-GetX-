import 'package:firebase_test/res/colors/colours.dart';
import 'package:firebase_test/view/Home_Page.dart';
import 'package:firebase_test/view/Widget/Address_information.dart';
import 'package:firebase_test/view/Widget/Order_canfrom_datail.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_storage/get_storage.dart';

var formkey = GlobalKey<FormState>();

class AllController extends GetxController {
  final box = GetStorage();
  RxBool ischange = false.obs;
  RxInt index = 0.obs;
  RxList data = [].obs;

  var data1 = [].obs;
  var name = TextEditingController().obs;
  var pincoad = TextEditingController().obs;
  var address = TextEditingController().obs;
  var num = TextEditingController().obs;
  var issuename = TextEditingController().obs;
  var issuenum = TextEditingController().obs;
  var issueemail = TextEditingController().obs;
  var issue = TextEditingController().obs;
  Razorpay _razorpay = Razorpay();

  RxBool isgopayment = false.obs;
  RxBool ischeckpaymethod = false.obs;

  final di = FirebaseFirestore.instance;
  CollectionReference _collectionReference = FirebaseFirestore.instance.collection("Product");

  Getdata(String arr) async {
    QuerySnapshot querySnapshot = await _collectionReference.get();
    data.value = querySnapshot.docs.map((doc) => doc.data()).toList();

    data1.value = [];
    if (data.value.length != 0 && data.value != null) {
      data.value.forEach((element) {
        String match = '';

        if (element['podname'].length >= arr.length) {
          for (int j = 0; j < arr.length; j++) {
            match += element['podname'][j];
          }
          print(
              "Show Data:::::::::${match.toLowerCase()}::::::::::::: ${arr.toLowerCase()}::::::::::::::: ${data.value.length}");
          if (match.toLowerCase() == arr.toLowerCase()) {
            data1.value.add(element);
          }
        }
      });
    }
  }

  Sendissue() {
    di.collection("issue").add({
      "issuename": issuename.value.text,
      "issuenum": issuenum.value.text,
      "issueemail": issueemail.value.text,
      "issue": issue.value.text
    });
    Get.back();
    Get.snackbar("Send", "send issue");
  }

  cencil(id) {
    di.collection("order").doc(id).update({"panding": "Cenciled"});
    Get.back();
    Get.snackbar(
        borderRadius: 00,
        backgroundColor: Colors.purple.shade400,
        colorText: Colors.white,
        "Cencil",
        "Cencil your product");
  }

  openpopup() {
    Get.bottomSheet(
      backgroundColor: Colors.white,
      SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: Get.height * .04,
            ),
            Form(
                key: formkey,
                child: Column(
                  children: [
                    Center(
                        child: Container(
                            width: Get.width * .8,
                            child: TextFormField(
                              controller: name.value,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter your name";
                                } else if (value.isNum) {
                                  return "plese Enter your name";
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "Name",
                                labelText: "Name",
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                  ),
                                ),
                              ),
                            ))),
                    SizedBox(
                      height: Get.height * .04,
                    ),
                    Center(
                        child: Container(
                            width: Get.width * .8,
                            child: TextFormField(
                              controller: pincoad.value,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter your pincoad";
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "Pincoad",
                                labelText: "Pincoad",
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                  ),
                                ),
                              ),
                            ))),
                    SizedBox(
                      height: Get.height * .04,
                    ),
                    Center(
                        child: Container(
                            width: Get.width * .8,
                            child: TextFormField(
                              controller: num.value,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter your number";
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "Number",
                                labelText: "Number",
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                  ),
                                ),
                              ),
                            ))),
                    SizedBox(
                      height: Get.height * .04,
                    ),
                    Center(
                      child: Container(
                        width: Get.width * .8,
                        child: TextFormField(
                          controller: address.value,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter your address";
                            }
                          },
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: "Address",
                            labelText: "Address",
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
            SizedBox(
              height: Get.height * .01,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    saveaddress();
                  },
                  child: Container(
                    width: Get.width * .3,
                    height: Get.height * .07,
                    color: MyColours.purple.shade400,
                    child: Center(
                      child: Text(
                        "Save",
                        style: GoogleFonts.inter(
                            fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: Get.width * .1,
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  getaddress(
    String gaimg,
    var gapaise,
    String gadoc,
    String ganame,
  ) {
    if (di.collection("Address").id == null) {
      Get.offAll(AddressInformation());
    } else {
      Get.offAll(OrderCanfromDatail(
          odimage: gaimg, odname: ganame, odPrice: gapaise.toString(), oddesc: gadoc));
    }
  }

  saveaddress() {
    if (formkey.currentState!.validate()) {
      di.collection("Address").add({
        "Name": name.value.text,
        "issalected": true,
        "address": address.value.text,
        "pincoad": pincoad.value.text,
        "num": num.value.text,
      });
      Get.back();
      Get.snackbar("Save", "Save Address",
          borderRadius: 00, colorText: Colors.white, backgroundColor: Colors.purple.shade400);
    }
  }

  postcart({
    required var img,
    required var price,
    required var name,
    required int qty,
    required var Desc,
  }) async {
    di.collection("Cart").add(
        {"Image": img, "Name": name, "price": price, "decs": Desc, "qty": qty, "totlep": price});
    Get.snackbar(
        "congretchulation",
        borderRadius: 00,
        backgroundColor: Colors.purple.shade400,
        colorText: Colors.white,
        "Added your product in chat");
  }

  onpay() {
    var options = {
      'key': 'rzp_test_GcZZFDPP0jHtC4',
      'amount': 1000,
      'name': 'Meelance_pay',
      'description': 'pay_now',
      'prefill': {'contact': '9876543210', 'email': 'inof@ecom_pay.in'}
    };
    _razorpay.open(options);
  }
  savecashdilevy() {
    ischeckpaymethod.value = true;
    Get.snackbar("Sacsesfull", "Payment sacsesses");
    di.collection("order").add({
      "img": box.read("orderimg"),
      "price": box.read('orderprice').toString(),
      "name": box.read("ordername"),
      "order": box.read("orderqty"),
      "panding": "panding",
    });
    Get.offAll(HomePage());
  }

  cashondilevy() {
    Get.defaultDialog(
        title: "Payment",
        radius: 00,
        content: Column(
          children: [
            Text(
              "Payment with cash",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: Get.height * .01,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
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
                    savecashdilevy();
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
  }

  @override
  void onInit() {
    super.onInit();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);

    isgopayment.value = false;
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    Get.to(HomePage());
    Get.snackbar("Sacsesfull", "Payment sacsesses");
    di.collection("order").add({
      "img": box.read("orderimg"),
      "price": box.read('orderprice').toString(),
      "name": box.read("ordername"),
      "order": box.read("orderqty"),
      "panding": "panding",
    });
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Get.snackbar("Unsacsesfull", "Payment Unsacsesses");
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }
}
