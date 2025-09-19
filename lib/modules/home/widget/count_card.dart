import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

import '../../../controller/theme_controller.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/style.dart';

class CountCard extends StatelessWidget {
  final Color backgroundColor;
  final String title;
  final String? value;
  final double height;
  const CountCard({Key? key, required this.backgroundColor, required this.title, required this.value, required this.height}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: MediaQuery.of(context).size.width,
      padding:
      EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_DEFAULT),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.all(Radius.circular(10)),
        boxShadow: [
          BoxShadow(
            color:
            Colors.grey[Get.find<ThemeController>().darkTheme ? 700 : 300]!,
            blurRadius: 5,
            spreadRadius: 1,
          )
        ],
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        /* Image.asset(
          image,
          scale: .9,
        ),*/
        value != null
            ? Center(
              child: Text(
                value!,
                style:
                robotoBold.copyWith(fontSize: 28, color: Colors.black),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
            : Shimmer(
          duration: Duration(seconds: 2),
          enabled: value == null,
          color: Colors.grey[500]!,
          child: Container(
              height: 60,
              width: 50,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5))),
        ),
        SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
        Text(
          title,
          style: robotoMedium.copyWith(
              fontSize: Dimensions.FONT_SIZE_LARGE, color: Colors.black),
          textAlign: TextAlign.center,
        ),
      ]),
    );
  }
}
