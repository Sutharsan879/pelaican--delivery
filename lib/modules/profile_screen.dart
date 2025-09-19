import '../../../modules/widget/profile_widget.dart';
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
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.grey.shade100.withOpacity(0.7),
      body: GetBuilder<AuthController>(builder: (authController) {
        return authController.profileModel == null
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
          child:
          Column(
            children: [
              Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        width: width,
                        height: height*0.27,
                        color: Theme.of(context).primaryColor.withOpacity(0.3),
                      ),
                      Container(
                        width: width,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0,bottom: 15),
                              child: Align(
                                alignment:Alignment.center,
                                child: Text(
                                  '${authController.profileModel!.fName} ${authController.profileModel!.lName}',
                                  style: robotoMedium.copyWith(
                                      fontSize: Dimensions.FONT_SIZE_LARGE),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10,right: 10),
                              child: ProfileButton(
                                icon: Icons.notifications_none,
                                title: 'notification'.tr,
                                isButtonActive: authController.notification,
                                onTap: () {
                                  authController.setNotificationActive(
                                      !authController.notification);
                                },
                              ),
                            ),
                            Divider(color: Colors.grey.shade100,height: 10,),
                            // ProfileWidget(
                            //   icon: Icons.language,
                            //   title:  'Language'.tr,
                            //   onTap: () =>
                            //       Get.toNamed(RouteHelper.getLanguageRoute()),),
                            ProfileWidget(
                              icon:   Icons.lock_outline,
                              title:  'change_password'.tr,
                              onTap: () => Get.toNamed(
                                  RouteHelper.getResetPasswordRoute(
                                      '', '', 'password-change')),),
                            ProfileWidget(
                              icon:Icons.edit_outlined,
                              title:  'edit_profile'.tr,
                              onTap: () => Get.toNamed(
                                  RouteHelper.getUpdateProfileRoute()),),
                            ProfileWidget(
                              icon:IconlyLight.dangerCircle,
                              title:  'terms_condition'.tr,
                              onTap: () =>
                                  Get.toNamed(RouteHelper.getTermsRoute()),),
                            ProfileWidget(
                              icon: IconlyLight.shieldDone,
                              title:  'privacy_policy'.tr,
                              onTap: () =>
                                  Get.toNamed(RouteHelper.getPrivacyRoute()),),
                            ProfileWidget(
                              icon: IconlyLight.logout,
                              title:   'logout'.tr,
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
                              },isDivider: true,),
                            const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('${'version'.tr}:',
                                      style: robotoRegular.copyWith(
                                          fontSize:
                                          Dimensions.FONT_SIZE_EXTRA_SMALL)),
                                  const SizedBox(
                                      width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                                  Text(AppConstants.APP_VERSION.toString(),
                                      style: robotoMedium.copyWith(
                                          fontSize:
                                          Dimensions.FONT_SIZE_EXTRA_SMALL)),
                                ]),
                          ],
                        ),
                      )
                    ],
                  ),
                  Positioned(
                    top: height*0.23,
                    child: Container(
                      width: width,
                      height: height*0.05,
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))
                      ),
                    ),
                  ),
                  Positioned(
                    top: MediaQuery.of(context).padding.top+10, left: 0, right: 0,
                    child: Text(
                      'profile'.tr, textAlign: TextAlign.center,
                      style: robotoRegular.copyWith(fontSize: Dimensions.FONT_SIZE_LARGE, color: Theme.of(context).cardColor,fontWeight: FontWeight.bold),
                    ),
                  ),
                  Positioned(
                    top: 110, left: 0, right: 0,
                    child:  Container(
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
                  ),
                ],
              )
            ],
          ),
        );
      }),
    );
  }
}
