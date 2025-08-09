import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:firebase_test/res/colors/colours.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ContentUs extends StatelessWidget {
  const ContentUs({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
          child: Text("Content Us"),
        ),
      ),
      body: SingleChildScrollView(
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
                              controller: allController.issuename.value,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter your name";
                                } else if (value.isNum) {
                                  return "plese Enter your name";
                                }
                              },
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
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
                              controller: allController.issuenum.value,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter your number";
                                }
                              },
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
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
                              controller: allController.issueemail.value,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter your email";
                                }
                              },
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                hintText: "Email",
                                labelText: "Email",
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
                          controller: allController.issue.value,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter your issue";
                            }
                          },
                          maxLines: 3,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            hintText: "Issue",
                            labelText: "Issue",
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
              height: Get.height * .2,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    allController.Sendissue();
                  },
                  child: Container(
                    width: Get.width * .3,
                    height: Get.height * .07,
                    color: MyColours.purple.shade400,
                    child: Center(
                      child: Text(
                        "Send",
                        style: GoogleFonts.inter(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: Get.width * .05,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
