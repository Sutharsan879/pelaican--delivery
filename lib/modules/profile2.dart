import '../../../modules/widget/profile_bg_widget.dart';
import '../../../modules/widget/profile_button.dart';

import '../controller/auth_controller.dart';
import '../controller/splash_controller.dart';
import '../utils/route_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:get/get.dart';
import '../utils/constant.dart';
import '../utils/dimensions.dart';
import '../utils/images.dart';
import '../utils/style.dart';
import '../utils/widgets/confirm_dialog.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();

    Get.find<AuthController>().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100.withOpacity(0.7),
      body: GetBuilder<AuthController>(builder: (authController) {
        return authController.profileModel == null
            ? Center(child: CircularProgressIndicator())
            : ProfileBgWidget(
          backButton: false,
          mainWidget: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Center(
                  child: Container(
                    width: 1170,
                    color: Colors.grey.shade100.withOpacity(0.7),
                    padding:
                    const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                    child: Column(children: [
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                              width: 2, color: Theme.of(context).cardColor),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: ClipOval(
                            child: FadeInImage.assetNetwork(
                              placeholder: Images.placeholder,
                              image:
                              '${Get.find<SplashController>().configModel!.baseUrls.deliveryManImageUrl}'
                                  '/${authController.profileModel != null ? authController.profileModel!.image : ''}',
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                              imageErrorBuilder: (c, o, s) => Image.asset(
                                  Images.placeholder,
                                  height: 100,
                                  width: 100,
                                  fit: BoxFit.cover),
                            )),
                      ),
                      Text(
                        '${authController.profileModel!.fName} ${authController.profileModel!.lName}',
                        style: robotoMedium.copyWith(
                            fontSize: Dimensions.FONT_SIZE_LARGE),
                      ),
                      SizedBox(height: 30),
                      ProfileButton(
                        icon: Icons.notifications_none,
                        title: 'notification'.tr,
                        isButtonActive: authController.notification,
                        onTap: () {
                          authController.setNotificationActive(
                              !authController.notification);
                        },
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      ListTile(
                          contentPadding: EdgeInsets.zero,
                          minLeadingWidth: 0,
                          onTap: () =>
                              Get.toNamed(RouteHelper.getLanguageRoute()),
                          leading: Icon(
                            Icons.language,
                            color: Theme.of(context).primaryColor,
                          ),
                          title: Text(
                            'Language'.tr,
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.FONT_SIZE_LARGE),
                          ),
                          trailing: Icon(
                            IconlyLight.arrowRight2,
                            color: Theme.of(context).shadowColor,
                          )),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      ListTile(
                          contentPadding: EdgeInsets.zero,
                          minLeadingWidth: 0,
                          onTap: () => Get.toNamed(
                              RouteHelper.getResetPasswordRoute(
                                  '', '', 'password-change')),
                          leading: Icon(
                            Icons.lock_outline,
                            color: Theme.of(context).primaryColor,
                          ),
                          title: Text(
                            'change_password'.tr,
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.FONT_SIZE_LARGE),
                          ),
                          trailing: Icon(
                            IconlyLight.arrowRight2,
                            color: Theme.of(context).shadowColor,
                          )),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      ListTile(
                          contentPadding: EdgeInsets.zero,
                          minLeadingWidth: 0,
                          onTap: () => Get.toNamed(
                              RouteHelper.getUpdateProfileRoute()),
                          leading: Icon(
                            Icons.edit_outlined,
                            color: Theme.of(context).primaryColor,
                          ),
                          title: Text(
                            'edit_profile'.tr,
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.FONT_SIZE_LARGE),
                          ),
                          trailing: Icon(
                            IconlyLight.arrowRight2,
                            color: Theme.of(context).shadowColor,
                          )),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      ListTile(
                          contentPadding: EdgeInsets.zero,
                          minLeadingWidth: 0,
                          onTap: () =>
                              Get.toNamed(RouteHelper.getTermsRoute()),
                          leading: Icon(
                            IconlyLight.dangerCircle,
                            color: Theme.of(context).primaryColor,
                          ),
                          title: Text(
                            'terms_condition'.tr,
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.FONT_SIZE_LARGE),
                          ),
                          trailing: Icon(
                            IconlyLight.arrowRight2,
                            color: Theme.of(context).shadowColor,
                          )),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      ListTile(
                          contentPadding: EdgeInsets.zero,
                          minLeadingWidth: 0,
                          onTap: () =>
                              Get.toNamed(RouteHelper.getPrivacyRoute()),
                          leading: Icon(
                            IconlyLight.shieldDone,
                            color: Theme.of(context).primaryColor,
                          ),
                          title: Text(
                            'privacy_policy'.tr,
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.FONT_SIZE_LARGE),
                          ),
                          trailing: Icon(
                            IconlyLight.arrowRight2,
                            color: Theme.of(context).shadowColor,
                          )),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      ListTile(
                          contentPadding: EdgeInsets.zero,
                          minLeadingWidth: 0,
                          onTap: () {
                            Get.back();
                            Get.dialog(ConfirmationDialog(
                                icon: Images.support,
                                description: 'are_you_sure_to_logout'.tr,
                                isLogOut: true,
                                onYesPressed: () {
                                  Get.find<AuthController>()
                                      .clearSharedData();
                                  Get.find<AuthController>()
                                      .stopLocationRecord();
                                  Get.offAllNamed(
                                      RouteHelper.getSignInRoute());
                                }));
                          },
                          leading: Icon(
                            IconlyLight.logout,
                            color: Theme.of(context).primaryColor,
                          ),
                          title: Text(
                            'logout'.tr,
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.FONT_SIZE_LARGE),
                          ),
                          trailing: Icon(
                            IconlyLight.arrowRight2,
                            color: Theme.of(context).shadowColor,
                          )),
                      /*  ProfileButton(
                icon: Icons.logout,
                title: 'logout'.tr,
                onTap: () {
                  Get.back();
                  Get.dialog(ConfirmationDialog(
                      icon: Images.support,
                      description: 'are_you_sure_to_logout'.tr,
                      isLogOut: true,
                      onYesPressed: () {
                        Get.find<AuthController>()
                            .clearSharedData();
                        Get.find<AuthController>()
                            .stopLocationRecord();
                        Get.offAllNamed(
                            RouteHelper.getSignInRoute());
                      }));
                }
            ),*/
                      SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('${'version'.tr}:',
                                style: robotoRegular.copyWith(
                                    fontSize:
                                    Dimensions.FONT_SIZE_EXTRA_SMALL)),
                            SizedBox(
                                width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                            Text(AppConstants.APP_VERSION.toString(),
                                style: robotoMedium.copyWith(
                                    fontSize:
                                    Dimensions.FONT_SIZE_EXTRA_SMALL)),
                          ]),
                    ]),
                  ))),
        );
      }),
    );
  }
}
