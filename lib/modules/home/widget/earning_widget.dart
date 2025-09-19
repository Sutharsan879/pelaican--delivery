import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/price_converter.dart';
import '../../../utils/style.dart';

class EarningWidget extends StatelessWidget {
  final String title;
  final double? amount;
  const EarningWidget({Key? key, required this.title, required this.amount})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Column(children: [
      Text(
        title,
        style: robotoMedium.copyWith(
            fontSize: Dimensions.FONT_SIZE_SMALL, color: Colors.black),
      ),
      const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
      amount != null
          ? Text(
              PriceConverter.convertPrice(amount!),
              style: robotoMedium.copyWith(
                  fontSize: Dimensions.FONT_SIZE_EXTRA_SMALL,
                  color: Colors.black),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          : Shimmer(
              duration: const Duration(seconds: 2),
              enabled: amount == null,
              color: Colors.grey[500]!,
              child: Container(height: 20, width: 40, color: Colors.white),
            ),
    ]));
  }
}
