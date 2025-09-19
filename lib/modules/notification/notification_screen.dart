import 'package:flutter/material.dart';
import '../../controller/notification_controller.dart';
import '../../controller/splash_controller.dart';
import '../../controller/theme_controller.dart';
import '../../utils/date_converter.dart';
import '../../utils/images.dart';
import 'package:get/get.dart';
import '../../utils/dimensions.dart';
import '../../utils/style.dart';
import '../home/widget/custom_app_bar.dart';
import 'notification_dialog.dart';

class NotificationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.find<NotificationController>().getNotificationList();

    return Scaffold(
      appBar: CustomAppBar(title: 'notification'.tr),
      body:
      GetBuilder<NotificationController>(builder: (notificationController) {
        if (notificationController.notificationList != null) {
          notificationController.saveSeenNotificationCount(
              notificationController.notificationList!.length);
        }
        List<DateTime> dateTimeList = [];
        return notificationController.notificationList != null
            ? notificationController.notificationList!.isNotEmpty
            ? RefreshIndicator(
          onRefresh: () async {
            await notificationController.getNotificationList();
          },
          child: Scrollbar(
              child: SingleChildScrollView(
                  child: Center(
                      child: SizedBox(
                          width: 1170,
                          child: ListView.builder(
                            itemCount: notificationController
                                .notificationList!.length,
                            padding: EdgeInsets.zero,
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              DateTime originalDateTime =
                              DateConverter.dateTimeStringToDate(
                                  notificationController
                                      .notificationList![index]
                                      .createdAt!);
                              DateTime convertedDate = DateTime(
                                  originalDateTime.year,
                                  originalDateTime.month,
                                  originalDateTime.day);
                              bool addTitle = false;
                              if (!dateTimeList
                                  .contains(convertedDate)) {
                                addTitle = true;
                                dateTimeList.add(convertedDate);
                              }
                              return Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    addTitle
                                        ? Padding(
                                      padding:
                                      EdgeInsets.fromLTRB(
                                          10, 10, 10, 10),
                                      child: Text(DateConverter
                                          .dateTimeStringToDateOnly(
                                          notificationController
                                              .notificationList![
                                          index]
                                              .createdAt!)),
                                    )
                                        : SizedBox(),
                                    Padding(
                                      padding:
                                      const EdgeInsets.all(6.0),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .cardColor,
                                          borderRadius:
                                          BorderRadius.all(
                                              Radius.circular(
                                                  10)),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors
                                                  .grey[Get.find<
                                                  ThemeController>()
                                                  .darkTheme
                                                  ? 700
                                                  : 300]!,
                                              blurRadius: 5,
                                              spreadRadius: 1,
                                            )
                                          ],
                                        ),
                                        child: ListTile(
                                          onTap: () {
                                            showDialog(
                                                context: context,
                                                builder: (BuildContext
                                                context) {
                                                  return NotificationDialog(
                                                      notificationModel:
                                                      notificationController
                                                          .notificationList![
                                                      index]);
                                                });
                                          },
                                          leading: ClipOval(
                                              child: FadeInImage
                                                  .assetNetwork(
                                                placeholder:
                                                Images.placeholder,
                                                height: 40,
                                                width: 40,
                                                fit: BoxFit.cover,
                                                image:
                                                '${Get.find<SplashController>().configModel!.baseUrls.notificationImageUrl}'
                                                    '/${notificationController.notificationList![index].image}',
                                                imageErrorBuilder: (c, o,
                                                    s) =>
                                                    Image.asset(
                                                        Images
                                                            .placeholder,
                                                        height: 40,
                                                        width: 40,
                                                        fit:
                                                        BoxFit.cover),
                                              )),
                                          title: Text(
                                            notificationController
                                                .notificationList![
                                            index]
                                                .title ??
                                                '',
                                            style: robotoMedium.copyWith(
                                                fontSize: Dimensions
                                                    .FONT_SIZE_SMALL),
                                          ),
                                          subtitle: Text(
                                            notificationController
                                                .notificationList![
                                            index]
                                                .description ??
                                                '',
                                            style: robotoRegular.copyWith(
                                                fontSize: Dimensions
                                                    .FONT_SIZE_SMALL),
                                          ),
                                        ),
                                      ),
                                    ), /*
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: Dimensions
                                                        .PADDING_SIZE_SMALL),
                                                child: Divider(
                                                    color: Theme.of(context)
                                                        .disabledColor),
                                              ),*/
                                  ]);
                            },
                          ))))),
        )
            : Center(child: Text('no_notification_found'.tr))
            : Center(child: CircularProgressIndicator());
      }),
    );
  }
}
