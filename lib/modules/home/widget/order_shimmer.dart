import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/images.dart';

class OrderShimmer extends StatelessWidget {
  final bool isEnabled;
  const OrderShimmer({super.key, required this.isEnabled});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: Dimensions.PADDING_SIZE_SMALL),
      padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
        boxShadow: [const BoxShadow(color: Colors.grey, blurRadius: 5, spreadRadius: 1)],
      ),
      child: Shimmer(
        duration: const Duration(seconds: 2),
        enabled: isEnabled,
        child: Column(children: [

          Row(children: [
            Container(height: 15, width: 100, color: Colors.grey[300]),
            const Expanded(child: SizedBox()),
            Container(width: 7, height: 7, decoration: BoxDecoration(color: Theme.of(context).primaryColor, shape: BoxShape.circle)),
            const SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
            Container(height: 15, width: 70, color: Colors.grey[300]),
          ]),
          const SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

          Row(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.start, children: [
            Image.asset(Images.house, width: 20, height: 15),
            const SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
            Container(height: 15, width: 200, color: Colors.grey[300]),
          ]),
          const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

          Row(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.start, children: [
            const Icon(Icons.location_on, size: 20),
            const SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
            Container(height: 15, width: 200, color: Colors.grey[300]),
          ]),
          const SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

          Row(children: [
            Expanded(child: Container(height: 50, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(5)))),
            const SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
            Expanded(child: Container(height: 50, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(5)))),
          ]),

        ]),
      ),
    );
  }
}
