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

class SignInScreen extends StatefulWidget {
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final FocusNode _phoneFocus = FocusNode();

  final FocusNode _passwordFocus = FocusNode();

  final TextEditingController _phoneController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();
  String? countryDialCode;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    countryDialCode =
    Get.find<AuthController>().getUserCountryCode().isNotEmpty
        ? Get.find<AuthController>().getUserCountryCode()
        : CountryCode.fromCountryCode(
        Get.find<SplashController>().configModel!.country)
        .dialCode;
    _phoneController.text = Get.find<AuthController>().getUserNumber() ?? '';
    _passwordController.text =
        Get.find<AuthController>().getUserPassword() ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.grey.shade100,
      body: SingleChildScrollView(
        child:  GetBuilder<AuthController>(builder: (authController) {
          return Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 230,
                        color: Theme.of(context).primaryColor,
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(height: 50,),
                            Image(image: AssetImage(Images.logo_name),height: 60,width: 200,color: Colors.white,),
                            Text("Login to Your Account",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18,color: Colors.white70),)
                          ],
                        ),
                      ),
                      Container(
                        width:MediaQuery.of(context).size.width,
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(topRight: Radius.circular(30),topLeft: Radius.circular(30))
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 40),
                                child: Text('sign_in'.tr.toUpperCase(),
                                    style: robotoBlack.copyWith(fontSize: 30,fontWeight: FontWeight.w600)),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10,top: 20,bottom: 10),
                              child: Text('phone'.tr,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14),),
                            ),
                            Container(
                              margin: const EdgeInsets.only(left: 10,right: 10),
                              decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.circular(Dimensions.RADIUS_SMALL),
                                color: Theme.of(context).cardColor,
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey.shade300,
                                      spreadRadius: 0.5,
                                      offset: const Offset(0, 1),
                                      blurRadius: 0.5)
                                ],
                              ),
                              child: Row(children: [
                                AbsorbPointer(
                                  absorbing: true,
                                  child: CountryCodePicker(
                                    onChanged: (countryCode) {
                                      // Won't be triggered
                                    },
                                    initialSelection: countryDialCode,
                                    favorite: [countryDialCode!],
                                    showDropDownButton: false,
                                    padding: EdgeInsets.zero,
                                    showFlagMain: true,
                                    textStyle: robotoRegular.copyWith(
                                      fontSize: 13,
                                      color: Theme.of(context).textTheme.bodyLarge!.color,
                                    ),
                                  ),
                                ),
                                // CountryCodePicker(
                                //   onChanged: (CountryCode countryCode) {
                                //     countryDialCode = countryCode.dialCode;
                                //   },
                                //   initialSelection: countryDialCode,
                                //   favorite: [countryDialCode!],
                                //   showDropDownButton: false,
                                //   padding: EdgeInsets.zero,
                                //   showFlagMain: true,
                                //   textStyle: robotoRegular.copyWith(
                                //     fontSize: 13,
                                //     color: Theme.of(context).textTheme.bodyLarge!.color,
                                //   ),
                                // ),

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
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10,top: 20,bottom: 10),
                              child: Text('password'.tr,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14),),
                            ),
                            Container(
                              margin: const EdgeInsets.only(left: 10,right: 10),
                              decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.circular(Dimensions.RADIUS_SMALL),
                                color: Theme.of(context).cardColor,
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey.shade300,
                                      spreadRadius: 0.5,
                                      offset: const Offset(0, 1),
                                      blurRadius: 0.5)
                                ],
                              ),
                              child: CustomTextField(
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
                                  title: Text('remember_me'.tr,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13),),
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                  horizontalTitleGap: 0,
                                ),
                              ),
                              TextButton(
                                onPressed: () =>
                                    Get.toNamed(RouteHelper.getForgotPassRoute()),
                                child: Text('${'forgot_password'.tr}?',style: TextStyle(fontWeight: FontWeight.w500,color: Theme.of(context).primaryColor,fontSize: 13),),
                              ),
                            ]),
                            SizedBox(height: 50),
                            !authController.isLoading
                                ? Padding(
                              padding: const EdgeInsets.only(left: 10,right: 10),
                              child: CustomButton(
                                buttonText: 'sign_in'.tr,
                                onPressed: () => _login(
                                    authController,
                                    _phoneController,
                                    _passwordController,
                                    countryDialCode!,
                                    context),
                              ),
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
                          ],
                        ),
                      )
                    ],
                  ),
                  Positioned(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 210),
                        child: Container(
                          height: 23,
                          decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: const BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))
                          ),
                        ),
                      )),
                  Positioned(
                    top: 160, left: 0, right: 0,
                    child:  Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                            width: 2, color: Theme.of(context).cardColor),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: ClipOval(
                          child: Image(image: AssetImage(Images.logo), height: 80,
                            width: 80,
                            fit: BoxFit.contain,)),
                    ),
                  ),
                ],)
            ],
          );
        }),
      ),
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
