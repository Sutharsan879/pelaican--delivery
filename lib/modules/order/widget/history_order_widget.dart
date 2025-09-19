import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/order_model.dart';
import '../../../utils/date_converter.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/images.dart';
import '../../../utils/route_helper.dart';
import '../../../utils/style.dart';
import '../order_details_screen.dart';
import '/../controller/splash_controller.dart';
import '../../../../controller/theme_controller.dart';

class HistoryOrderWidget extends StatelessWidget {
  final OrderModel orderModel;
  final bool isRunning;
  final int index;
  HistoryOrderWidget(
      {required this.orderModel,
      required this.isRunning,
      required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(
        RouteHelper.getOrderDetailsRoute(orderModel.id!),
        arguments: OrderDetailsScreen(
            orderModel: orderModel,
            isRunningOrder: isRunning,
            orderIndex: index),
      ),
      child: Container(
        padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
        margin: EdgeInsets.only(bottom: Dimensions.PADDING_SIZE_SMALL),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: [
            BoxShadow(
              color: Colors
                  .grey[Get.find<ThemeController>().darkTheme ? 700 : 300]!,
              blurRadius: 5,
              spreadRadius: 1,
            )
          ],
        ),
        child: Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
            child: FadeInImage.assetNetwork(
              placeholder: Images.placeholder,
              height: 70,
              width: 70,
              fit: BoxFit.cover,
              image:
                  '${Get.find<SplashController>().configModel!.baseUrls.restaurantImageUrl}'
                  '/${orderModel.restaurantLogo}',
              imageErrorBuilder: (c, o, s) => Image.asset(Images.placeholder,
                  height: 70, width: 70, fit: BoxFit.cover),
            ),
          ),
          SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text('${'order_id'.tr}:',
                    style: robotoRegular.copyWith(
                        fontSize: Dimensions.FONT_SIZE_SMALL)),
                SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                Text(
                  '#${orderModel.id}',
                  style: robotoMedium.copyWith(
                      fontSize: Dimensions.FONT_SIZE_SMALL),
                ),
              ]),
              SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
              Text(
                orderModel.restaurantName!,
                style: robotoMedium.copyWith(
                    fontSize: Dimensions.FONT_SIZE_SMALL,
                    color: Theme.of(context).primaryColor),
              ),
              SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
              Row(children: [
                Icon(Icons.access_time, size: 15),
                SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                Text(
                  DateConverter.dateTimeStringToDateTime(orderModel.createdAt!),
                  style: robotoRegular.copyWith(
                      color: Theme.of(context).disabledColor,
                      fontSize: Dimensions.FONT_SIZE_SMALL),
                ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}
