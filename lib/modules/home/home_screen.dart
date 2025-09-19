import 'dart:io';
import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';
import '../../controller/auth_controller.dart';
import '../../controller/notification_controller.dart';
import '../../controller/order_controller.dart';
import '../../controller/theme_controller.dart';
import '../../utils/price_converter.dart';
import '../../utils/route_helper.dart';
import '../dashboard/custom_alert_dialog.dart';
import '../order/running_order_screen.dart';
import '/modules/home/widget/order_shimmer.dart';
import '/modules/home/widget/order_widget.dart';
import '/modules/home/widget/earning_widget.dart';
import '../../../modules/home/widget/count_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import '../../utils/dimensions.dart';
import '../../utils/images.dart';
import '../../utils/style.dart';
import '../../utils/widgets/confirm_dialog.dart';
import '../../utils/widgets/custome_snack_bar.dart';
import '../../utils/widgets/title_widgets.dart';
import 'package:geolocator/geolocator.dart';

class HomeScreen extends StatelessWidget {
  Future<void> _loadData() async {
    Get.find<OrderController>().getIgnoreList();
    Get.find<OrderController>().removeFromIgnoreList();
    await Get.find<AuthController>().getProfile();
    await Get.find<OrderController>().getCurrentOrders();
    await Get.find<NotificationController>().getNotificationList();
   // bool? isOptimized = await isBatteryOptimizationEnabled();
    // if (isOptimized != null && isOptimized) {
    //   openBatteryOptimizationSettings();
    // }
  }

  Future<bool?> isBatteryOptimizationEnabled() async {
    if (Platform.isAndroid) {
      return true;
    }
    return null;
  }
  void openBatteryOptimizationSettings() {
    if (Platform.isAndroid) {
      const intent = AndroidIntent(
        action: 'android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS',
        flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
      );
      intent.launch();
    }
  }


  @override
  Widget build(BuildContext context) {
    _loadData();

    return Scaffold(
      backgroundColor: Colors.grey.shade100.withOpacity(0.7),
      appBar: AppBar(
        backgroundColor: Theme.of(context).cardColor,
        leading: Padding(
          padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
          child: Image.asset(Images.logo, height: 30, width: 30),
        ),
        titleSpacing: 0,
        elevation: 0,
        /*title: Text(AppConstants.APP_NAME, maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoMedium.copyWith(
          color: Theme.of(context).textTheme.bodyText1.color, fontSize: Dimensions.FONT_SIZE_DEFAULT,
        )),*/
        title: Image.asset(Images.logo_name, width: 120),
        actions: [
          IconButton(
            icon: GetBuilder<NotificationController>(
                builder: (notificationController) {
              bool hasNewNotification = false;
              if (notificationController.notificationList != null) {
                hasNewNotification =
                    notificationController.notificationList!.length !=
                        notificationController.getSeenNotificationCount();
              }
              return Stack(children: [
                Icon(Icons.notifications,
                    size: 25,
                    color: Theme.of(context).textTheme.bodyLarge!.color),
                hasNewNotification
                    ? Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                                width: 1, color: Theme.of(context).cardColor),
                          ),
                        ))
                    : const SizedBox(),
              ]);
            }),
            onPressed: () => Get.toNamed(RouteHelper.getNotificationRoute()),
          ),
          GetBuilder<AuthController>(builder: (authController) {
            return GetBuilder<OrderController>(builder: (orderController) {
              return (authController.profileModel != null &&
                      orderController.currentOrderList != null)
                  ? FlutterSwitch(
                      width: 75,
                      height: 30,
                      valueFontSize: Dimensions.FONT_SIZE_EXTRA_SMALL,
                      showOnOff: true,
                      activeText: 'online'.tr,
                      inactiveText: 'offline'.tr,
                      activeColor: Theme.of(context).primaryColor,
                      value: authController.profileModel!.active == 1,
                      onToggle: (bool isActive) async {
                        if (!isActive &&
                            orderController.currentOrderList!.isNotEmpty) {
                          showCustomSnackBar('you_can_not_go_offline_now'.tr);
                        } else {
                          if (!isActive) {
                            Get.dialog(ConfirmationDialog(
                              icon: Images.warning,
                              description: 'are_you_sure_to_offline'.tr,
                              onYesPressed: () {
                                Get.back();
                                authController.updateActiveStatus();
                              },
                            ));
                          } else {
                            LocationPermission permission =
                                await Geolocator.checkPermission();
                            if (permission == LocationPermission.denied ||
                                permission ==
                                    LocationPermission.deniedForever ||
                                (GetPlatform.isIOS
                                    ? false
                                    : permission ==
                                        LocationPermission.whileInUse)) {
                              if (GetPlatform.isAndroid) {
                                Get.dialog(
                                    ConfirmationDialog(
                                      icon: Images.location_permission,
                                      iconSize: 200,
                                      hasCancel: false,
                                      description:
                                          'this_app_collects_location_data'.tr,
                                      onYesPressed: () {
                                        Get.back();
                                        _checkPermission(() => authController
                                            .updateActiveStatus());
                                      },
                                    ),
                                    barrierDismissible: false);
                              } else {
                                _checkPermission(
                                    () => authController.updateActiveStatus());
                              }
                            } else {
                              authController.updateActiveStatus();
                            }
                          }
                        }
                      },
                    )
                  : const SizedBox();
            });
          }),
          const SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          return await _loadData();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
          child: GetBuilder<AuthController>(builder: (authController) {
            return Column(children: [
              GetBuilder<OrderController>(builder: (orderController) {
                bool hasActiveOrder =
                    orderController.currentOrderList == null ||
                        orderController.currentOrderList!.isNotEmpty;
                bool hasMoreOrder = orderController.currentOrderList != null &&
                    orderController.currentOrderList!.isNotEmpty;
                return Column(children: [
                  hasActiveOrder
                      ? TitleWidget(
                          title: 'active_order'.tr,
                          onTap: hasMoreOrder
                              ? () {
                                  Get.toNamed(
                                      RouteHelper.getRunningOrderRoute(),
                                      arguments: RunningOrderScreen());
                                }
                              : null,
                        )
                      : const SizedBox(),
                  SizedBox(
                      height: hasActiveOrder
                          ? Dimensions.PADDING_SIZE_EXTRA_SMALL
                          : 0),
                  orderController.currentOrderList == null
                      ? OrderShimmer(
                          isEnabled: orderController.currentOrderList == null,
                        )
                      : orderController.currentOrderList!.isNotEmpty
                          ? OrderWidget(
                              orderModel: orderController.currentOrderList![0],
                              isRunningOrder: true,
                              orderIndex: 0,
                            )
                          : const SizedBox(),
                  SizedBox(
                      height:
                          hasActiveOrder ? Dimensions.PADDING_SIZE_DEFAULT : 0),
                ]);
              }),
              (authController.profileModel != null &&
                      authController.profileModel!.earnings == 1)
                  ? Column(children: [
                      TitleWidget(title: 'earnings'.tr),
                      const SizedBox(
                          height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                      Container(
                        padding:
                            const EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE),
                        decoration: BoxDecoration(
                          color: Theme.of(context).splashColor,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[
                                  Get.find<ThemeController>().darkTheme
                                      ? 700
                                      : 300]!,
                              blurRadius: 5,
                              spreadRadius: 1,
                            )
                          ],
                        ),
                        child: Column(children: [
                          Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const SizedBox(
                                    width: Dimensions.PADDING_SIZE_SMALL),
                                Image.asset(
                                  Images.wallet,
                                  width: 60,
                                  height: 60,
                                  color: Theme.of(context).primaryColor,
                                ),
                                const SizedBox(
                                    width: Dimensions.PADDING_SIZE_LARGE),
                                Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'balance'.tr,
                                        style: robotoMedium.copyWith(
                                            fontSize:
                                                Dimensions.FONT_SIZE_SMALL,
                                            color: Colors.black),
                                      ),
                                      const SizedBox(
                                          height:
                                              Dimensions.PADDING_SIZE_SMALL),
                                      authController.profileModel != null
                                          ? Text(
                                              PriceConverter.convertPrice(
                                                  authController
                                                      .profileModel!.balance!),
                                              style: robotoBold.copyWith(
                                                  fontSize: 24,
                                                  color: Colors.black),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            )
                                          : Container(
                                              height: 30,
                                              width: 60,
                                              color: Colors.white),
                                    ]),
                              ]),
                          const SizedBox(height: 30),
                          Row(children: [
                            EarningWidget(
                              title: 'today'.tr,
                              amount:
                                  authController.profileModel?.todaysEarning,
                            ),
                            Container(
                                height: 30, width: 1, color: Colors.black),
                            EarningWidget(
                              title: 'this_week'.tr,
                              amount:
                                  authController.profileModel?.thisWeekEarning,
                            ),
                            Container(
                                height: 30, width: 1, color: Colors.black),
                            EarningWidget(
                              title: 'this_month'.tr,
                              amount:
                                  authController.profileModel?.thisMonthEarning,
                            ),
                          ]),
                        ]),
                      ),
                      const SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
                    ])
                  : const SizedBox(),
              TitleWidget(title: 'orders'.tr),
              const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
              Row(children: [
                Expanded(
                    child: CountCard(
                  // image: Images.today_order,
                  title: 'todays_orders'.tr,
                  backgroundColor: ThemeColor.styles1,
                  height: 140,
                  value:
                      authController.profileModel?.todaysOrderCount.toString(),
                )),
                const SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
                Expanded(
                    child: CountCard(
                  // image: Images.week_order,
                  title: 'this_week_orders'.tr,
                  backgroundColor: ThemeColor.styles2,
                  height: 140,
                  value: authController.profileModel?.thisWeekOrderCount
                      .toString(),
                )),
              ]),
              const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
              Row(
                children: [
                  Expanded(
                    child: CountCard(
                      //   image: Images.total_order,
                      title: 'total_orders'.tr,
                      backgroundColor: ThemeColor.styles3,
                      height: 140,
                      value: authController.profileModel?.orderCount.toString(),
                    ),
                  ),
                  const SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
                  Expanded(
                    child: CountCard(
                      // image: Images.amount,
                      title: 'cash_in_your_hand'.tr,
                      backgroundColor: ThemeColor.styles4,
                      height: 140,
                      value: PriceConverter.convertPrice(
                          authController.profileModel!.cashInHands!),
                    ),
                  ),
                ],
              ),

              /*TitleWidget(title: 'ratings'.tr),
              SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
              Container(
                padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(child: Text('my_ratings'.tr, style: robotoMedium.copyWith(
                    fontSize: Dimensions.FONT_SIZE_LARGE, color: Colors.white,
                  ))),
                  GetBuilder<AuthController>(builder: (authController) {
                    return Shimmer(
                      duration: Duration(seconds: 2),
                      enabled: authController.profileModel == null,
                      color: Colors.grey[500],
                      child: Column(children: [
                        Row(children: [
                          authController.profileModel != null ? Text(
                            authController.profileModel.avgRating.toString(),
                            style: robotoBold.copyWith(fontSize: 30, color: Colors.white),
                          ) : Container(height: 25, width: 40, color: Colors.white),
                          Icon(Icons.star, color: Colors.white, size: 35),
                        ]),
                        authController.profileModel != null ? Text(
                          '${authController.profileModel.ratingCount} ${'reviews'.tr}',
                          style: robotoRegular.copyWith(fontSize: Dimensions.FONT_SIZE_SMALL, color: Colors.white),
                        ) : Container(height: 10, width: 50, color: Colors.white),
                      ]),
                    );
                  }),
                ]),
              ),*/
            ]);
          }),
        ),
      ),
    );
  }

  void _checkPermission(Function callback) async {
    LocationPermission permission = await Geolocator.requestPermission();
   // permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        (GetPlatform.isIOS
            ? false
            : permission == LocationPermission.whileInUse)) {
      Get.dialog(
          CustomAlertDialog(
              description: 'you_denied'.tr,
              onOkPressed: () async {
                Get.back();
                await Geolocator.requestPermission();
                _checkPermission(callback);
              }),
          barrierDismissible: false);
    } else if (permission == LocationPermission.deniedForever) {
      Get.dialog(
          CustomAlertDialog(
              description: 'you_denied_forever'.tr,
              onOkPressed: () async {
                Get.back();
                await Geolocator.openAppSettings();
                _checkPermission(callback);
              }),
          barrierDismissible: false);
    } else {
      callback();
    }
  }
}
