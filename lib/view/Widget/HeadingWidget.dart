import 'package:get/get.dart';
import 'package:firebase_test/res/colors/colours.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Headingwidget extends StatelessWidget {
  final String title;
  final String desc;
  final VoidCallback ontap;
  const Headingwidget({Key? key, required this.title, required this.desc, required this.ontap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListTile(
        title: Text(
          title,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        trailing: InkWell(
          onTap: ontap,
          child: Container(
            height: Get.height * .05,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                width: 2,
                color: MyColours.purple.shade400,
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 15,
                ),
                Text(
                  "See More",
                  style:
                      GoogleFonts.inter(fontWeight: FontWeight.bold, color: MyColours.purple[400]),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: MyColours.purple[400],
                  size: 17,
                )
              ],
            ),
          ),
        ),
        subtitle: Text(
          desc,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
