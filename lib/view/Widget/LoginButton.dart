import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Loginbutton extends StatelessWidget {
  const Loginbutton({
    Key? key,
    required this.image,
    required this.ontap,
  }) : super(key: key);
  final String image;

  final VoidCallback ontap;
  @override
  Widget build(BuildContext context) {
    final height = Get.height;
    final width = Get.width;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: InkWell(
            onTap: ontap,
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(width: 1, color: Colors.grey.shade200),
                  color: Colors.grey.shade100),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      image,
                      fit: BoxFit.cover,
                      width: Get.width * .2,
                      height: Get.height * .1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
