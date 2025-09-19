import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../controller/theme_controller.dart';
import '../../../models/order_model.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/images.dart';
import '../../../utils/route_helper.dart';
import '../../../utils/style.dart';
import '../../../utils/widgets/custome_snack_bar.dart';
import '../../order/order_details_screen.dart';

class OrderWidget extends StatelessWidget {
  final OrderModel orderModel;
  final bool isRunningOrder;
  final int orderIndex;
  OrderWidget(
      {required this.orderModel,
      required this.isRunningOrder,
      required this.orderIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: Dimensions.PADDING_SIZE_SMALL),
      padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: [
          BoxShadow(
            color:
                Colors.grey[Get.find<ThemeController>().darkTheme ? 700 : 300]!,
            blurRadius: 5,
            spreadRadius: 1,
          )
        ],
      ),
      child: Column(children: [
        Row(children: [
          Text('${'order_id'.tr}:',
              style:
                  robotoRegular.copyWith(fontSize: Dimensions.FONT_SIZE_SMALL)),
          const SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
          Text('#${orderModel.id}',
              style:
                  robotoMedium.copyWith(fontSize: Dimensions.FONT_SIZE_SMALL)),
          const Expanded(child: SizedBox()),
          Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: orderModel.paymentMethod == 'cash_on_delivery'
                    ? Colors.red
                    : Colors.green,
                shape: BoxShape.circle,
              )),
          const SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
          Text(
            orderModel.paymentMethod == 'cash_on_delivery'
                ? 'cod'.tr
                : 'digitally_paid'.tr,
            style: robotoRegular.copyWith(fontSize: Dimensions.FONT_SIZE_SMALL),
          ),
        ]),
        const SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
        Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                  orderModel.orderStatus == 'picked_up'
                      ? Images.user
                      : Images.house,
                  width: 20,
                  height: 15),
              const SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
              Text(
                orderModel.orderStatus == 'picked_up'
                    ? 'customer_location'.tr
                    : 'restaurant_location'.tr,
                style: robotoRegular.copyWith(
                    fontSize: Dimensions.FONT_SIZE_SMALL),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ]),
        const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
        Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Icon(Icons.location_on, size: 20),
              const SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
              Expanded(
                  child: Text(
                orderModel.deliveryAddress!.address.toString(),
                style: robotoRegular.copyWith(
                    color: Theme.of(context).disabledColor,
                    fontSize: Dimensions.FONT_SIZE_SMALL),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )),
            ]),
        const SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
        Row(children: [
          Expanded(
            child: GFButton(
              onPressed: () {
                Get.toNamed(
                  RouteHelper.getOrderDetailsRoute(orderModel.id!),
                  arguments: OrderDetailsScreen(
                      orderModel: orderModel,
                      isRunningOrder: isRunningOrder,
                      orderIndex: orderIndex),
                );
              },
              // type: GFButtonType.outline,
              shape: GFButtonShape.standard,
              text: 'details'.tr,
              textStyle: robotoBold.copyWith(
                  fontSize: Dimensions.FONT_SIZE_SMALL,
                  color: Theme.of(context).cardColor),
              icon: Icon(Icons.menu_book,
                  color: Theme.of(context).cardColor, size: 20),
              color: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(width: Dimensions.PADDING_SIZE_LARGE),
          Expanded(
            child: GFButton(
              onPressed: () async {
                String? _url;
                if (orderModel.orderStatus == 'picked_up') {
                  _url =
                  'https://www.google.com/maps/dir/?api=1&destination=${orderModel.deliveryAddress!.latitude}'
                      ',${orderModel.deliveryAddress!.longitude}&mode=d';
                } else {
                  _url =
                  'https://www.google.com/maps/dir/?api=1&destination=${orderModel.restaurantLat}'
                      ',${orderModel.restaurantLng}&mode=d';
                }
                if(await canLaunchUrl(Uri.parse(_url))) {
                  await launchUrl(Uri.parse(_url));
                }else {
                  showCustomSnackBar('${'could_not_launch'.tr} $_url');
                }
              },
              text: 'direction'.tr,
              shape: GFButtonShape.standard,
              textStyle: robotoBold.copyWith(
                  fontSize: Dimensions.FONT_SIZE_SMALL,
                  color: Theme.of(context).cardColor),
              icon: Icon(Icons.directions,
                  color: Theme.of(context).cardColor, size: 20),
              color: ThemeColor.Green,
            ),
          ),
        ])
      ]),
    );
  }
}
