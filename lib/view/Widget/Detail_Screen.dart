import 'package:firebase_test/res/colors/colours.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';

class DetailScreen extends StatelessWidget {
  final String image;
  final List? otimg;
  final String name;
  final String Price;
  final String desc;
  final VoidCallback cartontap;
  final VoidCallback buyontap;
  const DetailScreen({
    Key? key,
    required this.image,
    required this.name,
    required this.Price,
    required this.desc,
    required this.cartontap,
    required this.buyontap,
    required this.otimg,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            CarouselSlider.builder(
                carouselController: CarouselSliderController(),
                itemCount: otimg?.length,
                itemBuilder: (context, index, idx) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                      imageUrl: otimg?[index] ??
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTootBIMp1j5XxJsZkvbToVvWsCKGEzxwowJQ&s",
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
                )),
            SizedBox(
              height: Get.height * .02,
            ),
            Row(
              children: [
                SizedBox(
                  width: Get.width * .04,
                ),
                Text(
                  name,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            SizedBox(
              width: Get.height * .03,
            ),
            Row(
              children: [
                SizedBox(
                  width: Get.width * .04,
                ),
                Text(
                  "₹${Price}",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                desc,
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            Spacer(),
            Row(
              children: [
                SizedBox(
                  width: Get.width * .05,
                ),
                InkWell(
                  onTap: cartontap,
                  child: Container(
                    color: MyColours.purple[400],
                    height: Get.height * .06,
                    width: Get.width * .4,
                    child: Center(
                        child: Text(
                      "Add to Cart",
                      style: GoogleFonts.inter(
                          color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                    )),
                  ),
                ),
                SizedBox(
                  width: Get.width * .05,
                ),
                InkWell(
                  onTap: buyontap,
                  child: Container(
                    color: MyColours.purple[400],
                    height: Get.height * .06,
                    width: Get.width * .4,
                    child: Center(
                        child: Text(
                      "Buy Now",
                      style: GoogleFonts.inter(
                          color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                    )),
                  ),
                )
              ],
            ),
            SizedBox(
              height: Get.height * .02,
            )
          ],
        ));
  }
}
