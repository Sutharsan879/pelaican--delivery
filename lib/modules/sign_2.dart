import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constant.dart';
import '../utils/dimensions.dart';
import '../utils/images.dart';
import '../utils/route_helper.dart';
import '../utils/style.dart';
import '../utils/widgets/custom_text_field.dart';
import '../utils/widgets/custom_button.dart';
import '../utils/widgets/custome_snack_bar.dart';
import '/../controller/auth_controller.dart';
import '/../controller/splash_controller.dart';

class SignInScreen extends StatelessWidget {
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    String? countryDialCode =
    Get.find<AuthController>().getUserCountryCode().isNotEmpty
        ? Get.find<AuthController>().getUserCountryCode()
        : CountryCode.fromCountryCode(
        Get.find<SplashController>().configModel!.country)
        .dialCode;
    _phoneController.text = Get.find<AuthController>().getUserNumber() ?? '';
    _passwordController.text =
        Get.find<AuthController>().getUserPassword() ?? '';

    return Scaffold(
      backgroundColor: Theme.of(context).splashColor,
      body: SafeArea(
          child: Center(
            child: Scrollbar(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                child: Center(
                  child: SizedBox(
                    width: 1170,
                    child: GetBuilder<AuthController>(builder: (authController) {
                      return Column(children: [
                        Image.asset(Images.logo, width: 100),
                        SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                        Image.asset(Images.logo_name, width: 100),
                        SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_LARGE),
                        Text('sign_in'.tr.toUpperCase(),
                            style: robotoBlack.copyWith(fontSize: 30)),
                        SizedBox(height: 50),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(Dimensions.RADIUS_SMALL),
                            color: Theme.of(context).cardColor,
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey[Get.isDarkMode ? 800 : 200]!,
                                  spreadRadius: 1,
                                  blurRadius: 5)
                            ],
                          ),
                          child: Column(children: [
                            Row(children: [
                              CountryCodePicker(
                                onChanged: (CountryCode countryCode) {
                                  countryDialCode = countryCode.dialCode;
                                },
                                initialSelection: countryDialCode,
                                favorite: [countryDialCode!],
                                showDropDownButton: true,
                                padding: EdgeInsets.zero,
                                showFlagMain: true,
                                textStyle: robotoRegular.copyWith(
                                  fontSize: Dimensions.FONT_SIZE_LARGE,
                                  color: Theme.of(context).textTheme.bodyLarge!.color,
                                ),
                              ),
                              Expanded(
                                  child: CustomTextField(
                                    hintText: 'phone'.tr,
                                    controller: _phoneController,
                                    focusNode: _phoneFocus,
                                    nextFocus: _passwordFocus,
                                    inputType: TextInputType.phone,
                                    divider: false,
                                  )),
                            ]),
                            Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: Dimensions.PADDING_SIZE_SMALL),
                                child: Divider(
                                  color: Colors.grey.shade100,
                                  height: 1,
                                  thickness: 1,
                                )),
                            CustomTextField(
                              hintText: 'password'.tr,
                              controller: _passwordController,
                              focusNode: _passwordFocus,
                              inputAction: TextInputAction.done,
                              inputType: TextInputType.visiblePassword,
                              prefixIcon: Images.lock,
                              isPassword: true,
                              onSubmit: (text) => GetPlatform.isWeb
                                  ? _login(
                                authController,
                                _phoneController,
                                _passwordController,
                                countryDialCode!,
                                context,
                              )
                                  : null,
                            ),
                          ]),
                        ),
                        SizedBox(height: 10),
                        Row(children: [
                          Expanded(
                            child: ListTile(
                              onTap: () => authController.toggleRememberMe(),
                              leading: Checkbox(
                                activeColor: Theme.of(context).primaryColor,
                                value: authController.isActiveRememberMe,
                                onChanged: (bool? isChecked) =>
                                    authController.toggleRememberMe(),
                              ),
                              title: Text('remember_me'.tr),
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              horizontalTitleGap: 0,
                            ),
                          ),
                          TextButton(
                            onPressed: () =>
                                Get.toNamed(RouteHelper.getForgotPassRoute()),
                            child: Text('${'forgot_password'.tr}?'),
                          ),
                        ]),
                        SizedBox(height: 50),
                        !authController.isLoading
                            ? CustomButton(
                          buttonText: 'sign_in'.tr,
                          onPressed: () => _login(
                              authController,
                              _phoneController,
                              _passwordController,
                              countryDialCode!,
                              context),
                        )
                            : Center(child: CircularProgressIndicator()),
                        SizedBox(
                            height: Get.find<SplashController>()
                                .configModel!
                                .toggleDmRegistration
                                ? Dimensions.PADDING_SIZE_SMALL
                                : 0),
                        Get.find<SplashController>()
                            .configModel!
                            .toggleDmRegistration
                            ? TextButton(
                          style: TextButton.styleFrom(
                            minimumSize: Size(1, 40),
                          ),
                          onPressed: () async {
                            if (await canLaunch(
                                '${AppConstants.BASE_URL}/deliveryman/apply')) {
                              launch(
                                  '${AppConstants.BASE_URL}/deliveryman/apply');
                            }
                          },
                          child: RichText(
                              text: TextSpan(children: [
                                TextSpan(
                                    text: '${'join_as_a'.tr} ',
                                    style: robotoRegular.copyWith(
                                        color: Theme.of(context).disabledColor)),
                                TextSpan(
                                    text: 'delivery_man'.tr,
                                    style: robotoMedium.copyWith(
                                        color: Theme.of(context)
                                            .textTheme
                                            .bodyLarge!
                                            .color)),
                              ])),
                        )
                            : SizedBox(),
                      ]);
                    }),
                  ),
                ),
              ),
            ),
          )),
    );
  }

  void _login(
      AuthController authController,
      TextEditingController phoneCtlr,
      TextEditingController passCtlr,
      String countryCode,
      BuildContext context) async {
    String phone = phoneCtlr.text.trim();
    String password = passCtlr.text.trim();

    String numberWithCountryCode = countryCode + phone;
    bool isValid = false;
    try {
      /*  PhoneNumber phoneNumber =
          await PhoneNumberUtil().parse(numberWithCountryCode);
      numberWithCountryCode =
          '+' + phoneNumber.countryCode + phoneNumber.nationalNumber;*/
      isValid = true;
    } catch (e) {}

    if (phone.isEmpty) {
      showCustomSnackBar('enter_phone_number'.tr);
    } else if (!isValid) {
      showCustomSnackBar('invalid_phone_number'.tr);
    } else if (password.isEmpty) {
      showCustomSnackBar('enter_password'.tr);
    } else if (password.length < 6) {
      showCustomSnackBar('password_should_be'.tr);
    } else {
      authController
          .login(numberWithCountryCode, password)
          .then((status) async {
        if (status.isSuccess) {
          if (authController.isActiveRememberMe) {
            authController.saveUserNumberAndPassword(
                phone, password, countryCode);
          } else {
            authController.clearUserNumberAndPassword();
          }
          await Get.find<AuthController>().getProfile();
          Get.offAllNamed(RouteHelper.getInitialRoute());
        } else {
          showCustomSnackBar(status.message!);
        }
      });
    }
  }
}
