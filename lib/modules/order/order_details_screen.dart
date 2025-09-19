import '../../../modules/order/widget/info_card.dart';
import '../../../modules/order/widget/order_product_widget.dart';
import '../../../modules/order/widget/slider_button.dart';
import '../../../modules/order/widget/verify_delivery_sheet.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';

import '../../models/order_model.dart';
import '../../utils/date_converter.dart';
import '../../utils/dimensions.dart';
import '../../utils/images.dart';
import '../../utils/style.dart';
import '../../utils/widgets/confirm_dialog.dart';
import '../../utils/widgets/custome_snack_bar.dart';
import '../home/widget/custom_app_bar.dart';
import '/../controller/auth_controller.dart';
import '/../controller/localization_controller.dart';
import '/../controller/order_controller.dart';
import '/../controller/splash_controller.dart';

class OrderDetailsScreen extends StatelessWidget {
  final OrderModel orderModel;
  final bool isRunningOrder;
  final int orderIndex;
  OrderDetailsScreen(
      {required this.orderModel,
      required this.isRunningOrder,
      required this.orderIndex});

  @override
  Widget build(BuildContext context) {
    bool cancelPermission =
        Get.find<SplashController>().configModel!.canceledByDeliveryman;
    bool selfDelivery =
        Get.find<AuthController>().profileModel!.type != 'zone_wise';
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    //  print("onMessage: ${message.data}");
      Get.find<OrderController>().getCurrentOrders();
      String _type = message.data['type'];
      if (isRunningOrder && _type == 'order_status') {
        Get.back();
      }
    });
    Get.find<OrderController>().getOrderDetails(orderModel.id!);
    bool restConfModel =
        Get.find<SplashController>().configModel!.orderConfirmationModel !=
            'deliveryman';
    bool showBottomView = orderModel.orderStatus == 'accepted' ||
        orderModel.orderStatus == 'confirmed' ||
        orderModel.orderStatus == 'processing' ||
        orderModel.orderStatus == 'handover' ||
        orderModel.orderStatus == 'picked_up' ||
        isRunningOrder;
    bool showSlider = (orderModel.paymentMethod == 'cash_on_delivery' &&
            orderModel.orderStatus == 'accepted' &&
            !restConfModel &&
            !selfDelivery) ||
        orderModel.orderStatus == 'handover' ||
        orderModel.orderStatus == 'picked_up';

    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: CustomAppBar(title: 'order_details'.tr),
      body: Padding(
        padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_EXTRA_SMALL),
        child: GetBuilder<OrderController>(
            init: OrderController(orderRepo: Get.find()),
            builder: (orderController) {
              return orderController.orderDetailsModel != null
                  ? Column(children: [
                      Expanded(
                          child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(children: [
                          DateConverter.isBeforeTime(orderModel.scheduleAt!)
                              ? (orderModel.orderStatus != 'delivered' &&
                                      orderModel.orderStatus != 'failed' &&
                                      orderModel.orderStatus != 'canceled')
                                  ? const Column(children: [])
                                  : const SizedBox()
                              : const SizedBox(),
                          Row(children: [
                            Text('${'order_id'.tr}:', style: robotoRegular),
                            const SizedBox(
                                width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                            Text(orderModel.id.toString(), style: robotoMedium),
                            const SizedBox(
                                width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                            const Expanded(child: SizedBox()),
                            Container(
                                height: 7,
                                width: 7,
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.green)),
                            const SizedBox(
                                width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                            Text(
                              orderModel.orderStatus!.tr,
                              style: robotoRegular,
                            ),
                          ]),
                          const SizedBox(
                              height: Dimensions.PADDING_SIZE_EXTRA_LARGE),
                          Text('your_food_will_be_delivered_within'.tr,
                              style: robotoRegular.copyWith(
                                  fontSize: Dimensions.FONT_SIZE_DEFAULT,
                                  color: Theme.of(context).disabledColor)),
                          const SizedBox(
                              height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                          Center(
                            child: Container(
                              width: 100,
                              decoration: BoxDecoration(
                                  //color: Theme.of(context).splashColor,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(4)),
                                  border: Border.all(
                                      color: Theme.of(context).shadowColor)),
                              child: Center(
                                child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        DateConverter.differenceInMinute(
                                                    orderModel
                                                        .restaurantDeliveryTime!,
                                                    orderModel.createdAt!,
                                                    orderModel.processingTime!,
                                                    orderModel.scheduleAt!) <
                                                5
                                            ? '1 - 5'
                                            : '${DateConverter.differenceInMinute(orderModel.restaurantDeliveryTime!, orderModel.createdAt!, orderModel.processingTime!, orderModel.scheduleAt!) - 5} '
                                                '- ${DateConverter.differenceInMinute(orderModel.restaurantDeliveryTime!, orderModel.createdAt!, orderModel.processingTime!, orderModel.scheduleAt!)}',
                                        style: robotoBold.copyWith(
                                            fontSize: Dimensions
                                                .FONT_SIZE_EXTRA_LARGE),
                                      ),
                                      const SizedBox(
                                          width: Dimensions
                                              .PADDING_SIZE_EXTRA_SMALL),
                                      Text('min'.tr,
                                          style: robotoMedium.copyWith(
                                              fontSize:
                                                  Dimensions.FONT_SIZE_LARGE,
                                              color: Theme.of(context)
                                                  .primaryColor)),
                                    ]),
                              ),
                            ),
                          ),
                          const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                          InfoCard(
                            title: 'restaurant_details'.tr,
                            addressModel: DeliveryAddress(
                                address: orderModel.restaurantAddress),
                            image:
                                '${Get.find<SplashController>().configModel!.baseUrls.restaurantImageUrl}/${orderModel.restaurantLogo}',
                            name: orderModel.restaurantName!,
                            phone: orderModel.restaurantPhone!,
                            latitude: orderModel.restaurantLat!,
                            longitude: orderModel.restaurantLng!,
                            showButton: orderModel.orderStatus != 'delivered',
                          ),
                          const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                          InfoCard(
                            title: 'customer_contact_details'.tr,
                            addressModel: orderModel.deliveryAddress!,
                            isDelivery: true,
                            image:
                                '${Get.find<SplashController>().configModel!.baseUrls.customerImageUrl}/${orderModel.customer!.image}',
                            name:
                                orderModel.deliveryAddress!.contactPersonName!,
                            phone: orderModel
                                .deliveryAddress!.contactPersonNumber!,
                            latitude: orderModel.deliveryAddress!.latitude!,
                            longitude: orderModel.deliveryAddress!.longitude!,
                            showButton: orderModel.orderStatus != 'delivered',
                          ),
                          const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                          Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical:
                                          Dimensions.PADDING_SIZE_EXTRA_SMALL),
                                  child: Row(children: [
                                    Text('${'item'.tr}:', style: robotoRegular),
                                    const SizedBox(
                                        width: Dimensions
                                            .PADDING_SIZE_EXTRA_SMALL),
                                    Text(
                                      orderController.orderDetailsModel!.length
                                          .toString(),
                                      style: robotoMedium.copyWith(
                                          color:
                                              Theme.of(context).primaryColor),
                                    ),
                                    const Expanded(child: SizedBox()),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal:
                                              Dimensions.PADDING_SIZE_SMALL,
                                          vertical: Dimensions
                                              .PADDING_SIZE_EXTRA_SMALL),
                                      decoration: BoxDecoration(
                                          color: Theme.of(context).primaryColor,
                                          borderRadius:
                                              BorderRadius.circular(5)),
                                      child: Text(
                                        orderModel.paymentMethod ==
                                                'cash_on_delivery'
                                            ? 'cod'.tr
                                            : orderModel.paymentMethod ==
                                                    'wallet'
                                                ? 'wallet_payment'.tr
                                                : 'digitally_paid'.tr,
                                        style: robotoRegular.copyWith(
                                            fontSize: Dimensions
                                                .FONT_SIZE_EXTRA_SMALL,
                                            color: Theme.of(context).cardColor),
                                      ),
                                    ),
                                  ]),
                                ),
                                Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: Dimensions.PADDING_SIZE_SMALL,
                                        horizontal: 05),
                                    child: Divider(
                                      color: Colors.grey.shade200,
                                      height: 1,
                                      thickness: 1,
                                    )),
                                const SizedBox(
                                    height: Dimensions.PADDING_SIZE_SMALL),
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount:
                                      orderController.orderDetailsModel!.length,
                                  itemBuilder: (context, index) {
                                    return OrderProductWidget(
                                        order: orderModel,
                                        orderDetails: orderController
                                            .orderDetailsModel![index]);
                                  },
                                ),
                                (orderModel.orderNote != null &&
                                        orderModel.orderNote!.isNotEmpty)
                                    ? Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                            Text('additional_note'.tr,
                                                style: robotoRegular),
                                            const SizedBox(
                                                height: Dimensions
                                                    .PADDING_SIZE_SMALL),
                                            Container(
                                              width: 1170,
                                              padding: const EdgeInsets.all(
                                                  Dimensions
                                                      .PADDING_SIZE_SMALL),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                border: Border.all(
                                                    width: 1,
                                                    color: Theme.of(context)
                                                        .disabledColor),
                                              ),
                                              child: Text(
                                                orderModel.orderNote!,
                                                style: robotoRegular.copyWith(
                                                    fontSize: Dimensions
                                                        .FONT_SIZE_SMALL,
                                                    color: Theme.of(context)
                                                        .disabledColor),
                                              ),
                                            ),
                                            const SizedBox(
                                                height: Dimensions
                                                    .PADDING_SIZE_LARGE),
                                          ])
                                    : const SizedBox(),
                              ]),
                        ]),
                      )),
                      showBottomView
                          ? ((orderModel.orderStatus == 'accepted' &&
                                      (orderModel.paymentMethod !=
                                              'cash_on_delivery' ||
                                          restConfModel ||
                                          selfDelivery)) ||
                                  orderModel.orderStatus == 'processing' ||
                                  orderModel.orderStatus == 'confirmed')
                              ? Container(
                                  padding: const EdgeInsets.all(
                                      Dimensions.PADDING_SIZE_DEFAULT),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        Dimensions.RADIUS_SMALL),
                                    border: Border.all(width: 1),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    orderModel.orderStatus == 'processing'
                                        ? 'food_is_preparing'.tr
                                        : 'food_waiting_for_cook'.tr,
                                    style: robotoMedium,
                                  ),
                                )
                              : showSlider
                                  ? (orderModel.paymentMethod ==
                                              'cash_on_delivery' &&
                                          orderModel.orderStatus ==
                                              'accepted' &&
                                          !restConfModel &&
                                          cancelPermission &&
                                          !selfDelivery)
                                      ? Row(children: [
                                          Expanded(
                                            child: GFButton(
                                              onPressed: () => Get.dialog(
                                                  ConfirmationDialog(
                                                    icon: Images.warning,
                                                    title:
                                                        'are_you_sure_to_cancel'
                                                            .tr,
                                                    description:
                                                        'you_want_to_cancel_this_order'
                                                            .tr,
                                                    onYesPressed: () {
                                                      orderController
                                                          .updateOrderStatus(
                                                              orderIndex,
                                                              'canceled',
                                                              back: true)
                                                          .then((success) {
                                                        if (success) {
                                                          Get.find<
                                                                  AuthController>()
                                                              .getProfile();
                                                          Get.find<
                                                                  OrderController>()
                                                              .getCurrentOrders();
                                                        }
                                                      });
                                                    },
                                                  ),
                                                  barrierDismissible: false),
                                              text: 'cancel'.tr,
                                              textStyle: robotoBold.copyWith(
                                                  fontSize: Dimensions
                                                      .FONT_SIZE_SMALL,
                                                  color: Theme.of(context)
                                                      .cardColor),
                                              color: Theme.of(context)
                                                  .primaryColor,
                                            ),
                                          ),
                                          const SizedBox(
                                              width: Dimensions
                                                  .PADDING_SIZE_SMALL),
                                          Expanded(
                                            child: GFButton(
                                              onPressed: () {
                                                Get.dialog(
                                                    ConfirmationDialog(
                                                      icon: Images.warning,
                                                      title:
                                                          'are_you_sure_to_confirm'
                                                              .tr,
                                                      description:
                                                          'you_want_to_confirm_this_order'
                                                              .tr,
                                                      onYesPressed: () {
                                                        orderController
                                                            .updateOrderStatus(
                                                                orderIndex,
                                                                'confirmed',
                                                                back: true)
                                                            .then((success) {
                                                          if (success) {
                                                            Get.find<
                                                                    AuthController>()
                                                                .getProfile();
                                                            Get.find<
                                                                    OrderController>()
                                                                .getCurrentOrders();
                                                          }
                                                        });
                                                      },
                                                    ),
                                                    barrierDismissible: false);
                                              },
                                              text: 'confirm'.tr,
                                              textStyle: robotoBold.copyWith(
                                                  fontSize: Dimensions
                                                      .FONT_SIZE_SMALL,
                                                  color: Theme.of(context)
                                                      .cardColor),
                                              color: ThemeColor.Green,
                                            ),
                                          ),
                                        ])
                                      : SliderButton(
                                          action: () {
                                            if (orderModel.paymentMethod ==
                                                    'cash_on_delivery' &&
                                                orderModel.orderStatus ==
                                                    'accepted' &&
                                                !restConfModel &&
                                                !selfDelivery) {
                                              Get.dialog(
                                                  ConfirmationDialog(
                                                    icon: Images.warning,
                                                    title:
                                                        'are_you_sure_to_confirm'
                                                            .tr,
                                                    description:
                                                        'you_want_to_confirm_this_order'
                                                            .tr,
                                                    onYesPressed: () {
                                                      orderController
                                                          .updateOrderStatus(
                                                              orderIndex,
                                                              'confirmed',
                                                              back: true)
                                                          .then((success) {
                                                        if (success) {
                                                          Get.find<
                                                                  AuthController>()
                                                              .getProfile();
                                                          Get.find<
                                                                  OrderController>()
                                                              .getCurrentOrders();
                                                        }
                                                      });
                                                    },
                                                  ),
                                                  barrierDismissible: false);
                                            } else if (orderModel.orderStatus ==
                                                'picked_up') {
                                              if (Get.find<SplashController>()
                                                      .configModel!
                                                      .orderDeliveryVerification ||
                                                  orderModel.paymentMethod ==
                                                      'cash_on_delivery') {
                                                Get.bottomSheet(
                                                    VerifyDeliverySheet(
                                                      orderIndex: orderIndex,
                                                      verify: Get.find<
                                                              SplashController>()
                                                          .configModel!
                                                          .orderDeliveryVerification,
                                                      orderAmount: orderModel
                                                          .orderAmount!,
                                                      cod: orderModel
                                                              .paymentMethod ==
                                                          'cash_on_delivery',
                                                    ),
                                                    isScrollControlled: true);
                                              } else {
                                                Get.find<OrderController>()
                                                    .updateOrderStatus(
                                                        orderIndex, 'delivered')
                                                    .then((success) {
                                                  if (success) {
                                                    Get.find<AuthController>()
                                                        .getProfile();
                                                    Get.find<OrderController>()
                                                        .getCurrentOrders();
                                                  }
                                                });
                                              }
                                            } else if (orderModel.orderStatus ==
                                                'handover') {
                                              if (Get.find<AuthController>()
                                                      .profileModel!
                                                      .active ==
                                                  1) {
                                                Get.find<OrderController>()
                                                    .updateOrderStatus(
                                                        orderIndex, 'picked_up')
                                                    .then((success) {
                                                  if (success) {
                                                    Get.find<AuthController>()
                                                        .getProfile();
                                                    Get.find<OrderController>()
                                                        .getCurrentOrders();
                                                  }
                                                });
                                              } else {
                                                showCustomSnackBar(
                                                    'make_yourself_online_first'
                                                        .tr);
                                              }
                                            }
                                          },
                                          label: Text(
                                            (orderModel.paymentMethod ==
                                                        'cash_on_delivery' &&
                                                    orderModel.orderStatus ==
                                                        'accepted' &&
                                                    !restConfModel &&
                                                    !selfDelivery)
                                                ? 'swipe_to_confirm_order'.tr
                                                : orderModel.orderStatus ==
                                                        'picked_up'
                                                    ? 'swipe_to_deliver_order'
                                                        .tr
                                                    : orderModel.orderStatus ==
                                                            'handover'
                                                        ? 'swipe_to_pick_up_order'
                                                            .tr
                                                        : '',
                                            style: robotoMedium.copyWith(
                                                fontSize:
                                                    Dimensions.FONT_SIZE_LARGE,
                                                color: Theme.of(context)
                                                    .primaryColor),
                                          ),
                                          dismissThresholds: 0.5,
                                          dismissible: false,
                                          shimmer: true,
                                          width: 1170,
                                          height: 60,
                                          buttonSize: 50,
                                          radius: 10,
                                          icon: Center(
                                              child: Icon(
                                            Get.find<LocalizationController>()
                                                    .isLtr
                                                ? Icons.double_arrow_sharp
                                                : Icons.keyboard_arrow_left,
                                            color: Colors.white,
                                            size: 20.0,
                                          )),
                                          isLtr:
                                              Get.find<LocalizationController>()
                                                  .isLtr,
                                          boxShadow:
                                              const BoxShadow(blurRadius: 0),
                                          buttonColor:
                                              Theme.of(context).primaryColor,
                                          backgroundColor:
                                              const Color(0xffF4F7FC),
                                          baseColor:
                                              Theme.of(context).primaryColor,
                                        )
                                  : const SizedBox()
                          : const SizedBox(),
                    ])
                  : const Center(child: CircularProgressIndicator());
            }),
      ),
    );
  }
}
