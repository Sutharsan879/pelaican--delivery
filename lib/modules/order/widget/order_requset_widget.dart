import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import '../../../models/order_model.dart';
import '../../../utils/date_converter.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/images.dart';
import '../../../utils/price_converter.dart';
import '../../../utils/route_helper.dart';
import '../../../utils/style.dart';
import '../../../utils/widgets/confirm_dialog.dart';
import '../../../utils/widgets/custome_snack_bar.dart';
import '../order_details_screen.dart';
import '/../controller/auth_controller.dart';
import '/../controller/order_controller.dart';
import '/../controller/splash_controller.dart';
import '../../../../controller/theme_controller.dart';

class OrderRequestWidget extends StatelessWidget {
  final OrderModel orderModel;
  final int index;
  final bool fromDetailsPage;
  final Function onTap;
  OrderRequestWidget(
      {required this.orderModel,
      required this.index,
      required this.onTap,
      this.fromDetailsPage = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.PADDING_SIZE_SMALL),
      padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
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
      child: GetBuilder<OrderController>(builder: (orderController) {
        return Column(children: [
          Row(children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
                child: FadeInImage.assetNetwork(
                  placeholder: Images.placeholder,
                  height: 45,
                  width: 45,
                  fit: BoxFit.cover,
                  image:
                      '${Get.find<SplashController>().configModel!.baseUrls.restaurantImageUrl}/${orderModel.restaurantLogo}',
                  imageErrorBuilder: (c, o, s) => Image.asset(
                      Images.placeholder,
                      height: 45,
                      width: 45,
                      fit: BoxFit.cover),
                )),
            SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(
                    orderModel.restaurantName!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: robotoRegular.copyWith(
                        fontSize: Dimensions.FONT_SIZE_SMALL),
                  ),
                  Text(
                    orderModel.restaurantAddress!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: robotoRegular.copyWith(
                        fontSize: Dimensions.FONT_SIZE_SMALL,
                        color: Theme.of(context).disabledColor),
                  ),
                ])),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.PADDING_SIZE_SMALL,
                  vertical: Dimensions.PADDING_SIZE_EXTRA_SMALL),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(5),
                border:
                    Border.all(color: Theme.of(context).primaryColor, width: 1),
              ),
              child: Column(children: [
                (Get.find<SplashController>().configModel!.showDmEarning &&
                        Get.find<AuthController>().profileModel!.earnings == 1)
                    ? Text(
                        PriceConverter.convertPrice(
                            orderModel.originalDeliveryCharge! +
                                orderModel.dmTips!),
                        style: robotoMedium.copyWith(
                            fontSize: Dimensions.FONT_SIZE_EXTRA_SMALL,
                            color: Theme.of(context).primaryColor),
                      )
                    : SizedBox(),
                Text(
                  orderModel.paymentMethod == 'cash_on_delivery'
                      ? 'cod'.tr
                      : 'digitally_paid'.tr,
                  style: robotoRegular.copyWith(
                      fontSize: Dimensions.FONT_SIZE_EXTRA_SMALL,
                      color: Theme.of(context).primaryColor),
                ),
              ]),
            ),
          ]),
          SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
          Padding(
            padding: const EdgeInsets.only(left: 55),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${orderModel.detailsCount} ${orderModel.detailsCount! > 1 ? 'items'.tr : 'item'.tr}',
                  style: robotoMedium.copyWith(
                      fontSize: Dimensions.FONT_SIZE_SMALL),
                ),
                SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
                Text(
                  '${DateConverter.timeDistanceInMin(orderModel.createdAt!)} ${'mins_ago'.tr}',
                  style: robotoBold.copyWith(
                      color: Theme.of(context).primaryColor),
                ),
              ],
            ),
          ),
          SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
          Row(children: [
            Expanded(
              child: GFButton(
                onPressed: () => Get.dialog(
                    ConfirmationDialog(
                      icon: Images.warning,
                      title: 'are_you_sure_to_ignore'.tr,
                      description: 'you_want_to_ignore_this_order'.tr,
                      onYesPressed: () {
                        orderController.ignoreOrder(index);
                        Get.back();
                        showCustomSnackBar('order_ignored'.tr, isError: false);
                      },
                    ),
                    barrierDismissible: false),
                shape: GFButtonShape.standard,
                text: 'ignore'.tr,
                textStyle: robotoBold.copyWith(
                    fontSize: Dimensions.FONT_SIZE_SMALL,
                    color: Theme.of(context).cardColor),
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(width: Dimensions.PADDING_SIZE_LARGE),
            Expanded(
              child: GFButton(
                onPressed: () => Get.dialog(
                    ConfirmationDialog(
                      icon: Images.warning,
                      title: 'are_you_sure_to_accept'.tr,
                      description: 'you_want_to_accept_this_order'.tr,
                      onYesPressed: () {
                        orderController
                            .acceptOrder(orderModel.id!, index, orderModel)
                            .then((isSuccess) {
                          if (isSuccess) {
                            onTap();
                            orderModel.orderStatus =
                                (orderModel.orderStatus == 'pending' ||
                                        orderModel.orderStatus == 'confirmed')
                                    ? 'accepted'
                                    : orderModel.orderStatus;
                            Get.toNamed(
                              RouteHelper.getOrderDetailsRoute(orderModel.id!),
                              arguments: OrderDetailsScreen(
                                orderModel: orderModel,
                                isRunningOrder: true,
                                orderIndex:
                                    orderController.currentOrderList!.length -
                                        1,
                              ),
                            );
                          } else {
                            Get.find<OrderController>().getLatestOrders();
                          }
                        });
                      },
                    ),
                    barrierDismissible: false),
                text: 'accept'.tr,
                shape: GFButtonShape.standard,
                textStyle: robotoBold.copyWith(
                    fontSize: Dimensions.FONT_SIZE_SMALL,
                    color: Theme.of(context).cardColor),
                color: ThemeColor.Green,
              ),
            ),
          ])
        ]);
      }),
    );
  }
}
