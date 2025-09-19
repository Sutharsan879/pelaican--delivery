import 'dart:async';
import '../../../modules/order/widget/order_requset_widget.dart';
import '../../utils/dimensions.dart';
import '../home/widget/custom_app_bar.dart';
import '/../controller/order_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderRequestScreen extends StatefulWidget {
  final Function onTap;
  OrderRequestScreen({required this.onTap});

  @override
  _OrderRequestScreenState createState() => _OrderRequestScreenState();
}

class _OrderRequestScreenState extends State<OrderRequestScreen> {
  Timer? _timer;

  @override
  initState() {
    super.initState();

    Get.find<OrderController>().getLatestOrders();
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      Get.find<OrderController>().getLatestOrders();
    });
  }

  @override
  void dispose() {
    super.dispose();

    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100.withOpacity(0.7),
      appBar: CustomAppBar(title: 'order_request'.tr, isBackButtonExist: false),
      body: GetBuilder<OrderController>(builder: (orderController) {
        return orderController.latestOrderList != null
            ? orderController.latestOrderList!.isNotEmpty
                ? RefreshIndicator(
                    onRefresh: () async {
                      await Get.find<OrderController>().getLatestOrders();
                    },
                    child: ListView.builder(
                      itemCount: orderController.latestOrderList!.length,
                      padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return OrderRequestWidget(
                            orderModel: orderController.latestOrderList![index],
                            index: index,
                            onTap: widget.onTap);
                      },
                    ),
                  )
                : Center(child: Text('no_order_request_available'.tr))
            : const Center(child: CircularProgressIndicator());
      }),
    );
  }
}
