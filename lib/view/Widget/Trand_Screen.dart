import 'package:firebase_test/contriller/all_Controller.dart';
import 'package:firebase_test/view/Widget/Detail_Screen.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TrandScreen extends StatefulWidget {
  const TrandScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<TrandScreen> createState() => _TrandScreenState();
}

class _TrandScreenState extends State<TrandScreen> {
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
          child: Text("Trand"),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
          stream:
              allController.di.collection("Product").where("trand", isEqualTo: true).snapshots(),
          builder: (context, AsyncSnapshot snapshot) {
            if (snapshot.data != null) {
              return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, crossAxisSpacing: 5),
                  shrinkWrap: true,
                  itemCount: snapshot.data.docs.length,
                  scrollDirection: Axis.vertical,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    var productdata = snapshot.data!.docs[index];
                    return Row(
                      children: [
                        SizedBox(
                          width: Get.width * .04,
                        ),
                        InkWell(
                          onTap: () {
                            allController.box.write("orderimg", productdata['podimg']);
                            allController.box.write("orderqty", 1);
                            allController.box.write("orderprice", productdata['podprice']);
                            allController.box.write("ordername", productdata['podname']);
                            Get.to(
                              DetailScreen(
                                buyontap: () {
                                  allController.getaddress(
                                      productdata['podimg'],
                                      productdata['podprice'],
                                      productdata['poddesc'],
                                      productdata['podname']);
                                },
                                cartontap: () {
                                  allController.postcart(
                                      qty: 1,
                                      Desc: productdata['poddesc'],
                                      img: productdata['podimg'],
                                      price: productdata['podprice'].toString(),
                                      name: productdata['podname']);
                                },
                                image: productdata['podimg'],
                                name: productdata['podname'],
                                Price: productdata['podprice'].toString(),
                                desc: productdata['poddesc'],
                                otimg: productdata['ottimg'],
                              ),
                            );

                            print(productdata['podimg']);
                            print(productdata['podname']);
                            print(" ₹${productdata['podprice']}");
                            print(productdata['poddesc']);
                          },
                          child: Container(
                            height: Get.height * .2,
                            width: Get.width * .4,
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                            child: Card(
                              shape:
                                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              child: Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: CachedNetworkImage(
                                      imageUrl: productdata['podimg'],
                                      width: Get.width,
                                      height: Get.height * .1,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) {
                                        return Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    height: Get.height * .01,
                                  ),
                                  Container(
                                    width: Get.width,
                                    height: Get.height * .04,
                                    child: ListTile(
                                      title: Text(
                                        productdata['podname'],
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      subtitle: Text(
                                        " ₹${productdata['podprice']}",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  });
            } else {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
          }),
    );
  }
}
