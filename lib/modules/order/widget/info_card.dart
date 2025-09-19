import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../controller/theme_controller.dart';
import '../../../models/order_model.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/images.dart';
import '../../../utils/style.dart';
import '../../../utils/widgets/custome_snack_bar.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String image;
  final String name;
  final DeliveryAddress addressModel;
  final String phone;
  final String latitude;
  final String longitude;
  final bool showButton;
  final bool isDelivery;
  InfoCard(
      {required this.title,
      required this.image,
      required this.name,
      required this.addressModel,
      required this.phone,
      required this.latitude,
      required this.longitude,
      required this.showButton,
      this.isDelivery = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_SMALL),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color:
                Colors.grey[Get.find<ThemeController>().darkTheme ? 700 : 300]!,
            blurRadius: 5,
            spreadRadius: 1,
          )
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
        SizedBox(
          width: MediaQuery.of(context).size.width * .99,
          child: Text(title,
              style: robotoMedium.copyWith(
                  fontSize: Dimensions.FONT_SIZE_SMALL, color: Colors.black45)),
        ),

        const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipOval(
              child: FadeInImage.assetNetwork(
            placeholder: Images.placeholder,
            height: 40,
            width: 40,
            fit: BoxFit.cover,
            image: image,
            imageErrorBuilder: (c, o, s) => Image.asset(Images.placeholder,
                height: 40, width: 40, fit: BoxFit.cover),
          )),
          const SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(name,
                    style: robotoMedium.copyWith(
                        fontSize: Dimensions.FONT_SIZE_SMALL)),
                const SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                Text(
                  addressModel.address!,
                  style: robotoRegular.copyWith(
                      fontSize: Dimensions.FONT_SIZE_SMALL,
                      color: Theme.of(context).disabledColor),
                ),
                isDelivery
                    ? Wrap(children: [
                        (addressModel.streetNumber != null &&
                                addressModel.streetNumber!.isNotEmpty)
                            ? Text(
                                '${'street_number'.tr}: ${addressModel.streetNumber!}, ',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: robotoRegular.copyWith(
                                    fontSize: Dimensions.FONT_SIZE_SMALL,
                                    color: Theme.of(context).hintColor),
                              )
                            : const SizedBox(),
                        (addressModel.house != null &&
                                addressModel.house!.isNotEmpty)
                            ? Text(
                                '${'house'.tr}: ${addressModel.house!}, ',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: robotoRegular.copyWith(
                                    fontSize: Dimensions.FONT_SIZE_SMALL,
                                    color: Theme.of(context).hintColor),
                              )
                            : const SizedBox(),
                        (addressModel.floor != null &&
                                addressModel.floor!.isNotEmpty)
                            ? Text(
                                '${'floor'.tr}: ${addressModel.floor!}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: robotoRegular.copyWith(
                                    fontSize: Dimensions.FONT_SIZE_SMALL,
                                    color: Theme.of(context).hintColor),
                              )
                            : const SizedBox(),
                      ])
                    : const SizedBox(),
                const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
              ])),
        ]),
        // Divider(height: Dimensions.PADDING_SIZE_LARGE),
        showButton
            ? Row(children: [
                Expanded(
                  child: GFButton(
                    onPressed: () async {
                      if (await canLaunch('tel:$phone')) {
                        launch('tel:$phone');
                      } else {
                        showCustomSnackBar('invalid_phone_number_found');
                      }
                    },
                    shape: GFButtonShape.standard,
                    text: 'call'.tr,
                    textStyle: robotoBold.copyWith(
                        fontSize: Dimensions.FONT_SIZE_SMALL,
                        color: Theme.of(context).cardColor),
                    icon: Icon(Icons.call,
                        color: Theme.of(context).cardColor, size: 20),
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                const SizedBox(width: Dimensions.PADDING_SIZE_LARGE),
                Expanded(
                  child: GFButton(
                    onPressed: () async {
                      String url =
                          'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude&mode=d';
                      if (await canLaunch(url)) {
                        await launch(url);
                      } else {
                        throw '${'could_not_launch'.tr} $url';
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
            : const SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
      ]),
    );
  }
}
