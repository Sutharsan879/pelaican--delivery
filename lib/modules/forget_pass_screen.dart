import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/dimensions.dart';
import '../utils/images.dart';
import '../utils/route_helper.dart';
import '../utils/style.dart';
import '../utils/widgets/custom_text_field.dart';
import '../utils/widgets/custom_button.dart';
import '../utils/widgets/custome_snack_bar.dart';
import '/../controller/auth_controller.dart';
import '/../controller/splash_controller.dart';

class ForgetPassScreen extends StatefulWidget {
  @override
  State<ForgetPassScreen> createState() => _ForgetPassScreenState();
}

class _ForgetPassScreenState extends State<ForgetPassScreen> {
  final TextEditingController _numberController = TextEditingController();
  String? _countryDialCode = CountryCode.fromCountryCode(
          Get.find<SplashController>().configModel!.country)
      .dialCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.grey.shade100,
      body: SingleChildScrollView(
                    child: Column(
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
                                  child:  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 50,),
                                      const Image(image: AssetImage(Images.logo_name),height: 60,width: 200,color: Colors.white,),
                                      Text('forgot_password'.tr,style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 18,color: Colors.white70),)
                                    ],
                                  ),
                                ),
                                Container(
                                  width:MediaQuery.of(context).size.width,
                                  decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(topRight: Radius.circular(30),topLeft: Radius.circular(30))
                                  ),
                                  child:Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 30,),
                                      Padding(
                                        padding: const EdgeInsets.all(20),
                                        child: Text('please_enter_mobile'.tr,
                                            style: const TextStyle(
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w500,
                                            ), textAlign: TextAlign.center,),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 10,top: 20,bottom: 10),
                                        child: Text('phone'.tr,style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 15),),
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
                                          CountryCodePicker(
                                            onChanged: (CountryCode countryCode) {
                                              _countryDialCode = countryCode.dialCode;
                                            },
                                            initialSelection: _countryDialCode,
                                            favorite: [_countryDialCode!],
                                            showDropDownButton: true,
                                            padding: EdgeInsets.zero,
                                            showFlagMain: true,
                                            textStyle: robotoRegular.copyWith(
                                              fontSize: 12,
                                              color: Theme.of(context).textTheme.bodyLarge!.color,
                                            ),
                                          ),
                                          Expanded(
                                              child: CustomTextField(
                                                controller: _numberController,
                                                inputType: TextInputType.phone,
                                                inputAction: TextInputAction.done,
                                                hintText: 'phone'.tr,
                                                onSubmit: (text) => GetPlatform.isWeb
                                                    ? _forgetPass(_countryDialCode!)
                                                    : null,
                                              )),
                                        ]),
                                      ),
                                      const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                                      GetBuilder<AuthController>(builder: (authController) {
                                        return !authController.isLoading
                                            ? Padding(
                                              padding: const EdgeInsets.only(left: 10,right: 10,top: 15),
                                              child: CustomButton(
                                                                                        buttonText: 'next'.tr,
                                                                                        onPressed: () => _forgetPass(_countryDialCode!),
                                                                                        /*Get.toNamed(RouteHelper.getVerificationRoute(
                                                                                  '+911234567890'))*/
                                                                                      ),
                                            )
                                            : const Center(child: CircularProgressIndicator());
                                      }),
                                    ],
                                  ) ,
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
                                child: const ClipOval(
                                    child: Image(image: AssetImage(Images.logo), height: 80,
                                      width: 80,
                                      fit: BoxFit.contain,)),
                              ),
                            ),
                            Positioned(
                              left: 0,
                              top: 25,
                              child: IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: const Icon(Icons.arrow_back_ios_rounded),
                                color: Theme.of(context).cardColor,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
    );
  }

  void _forgetPass(String countryCode) async {
    String phone = _numberController.text.trim();

    String numberWithCountryCode = countryCode + phone;
    bool isValid = false;
    try {
      /*PhoneNumber phoneNumber =
          await PhoneNumberUtil().parse(numberWithCountryCode);*/
     /* numberWithCountryCode =
          '+' + phoneNumber.countryCode + phoneNumber.nationalNumber;*/
      isValid = true;
    } catch (e) {}

    if (phone.isEmpty) {
      showCustomSnackBar('enter_phone_number'.tr);
    } else if (!isValid) {
      showCustomSnackBar('invalid_phone_number'.tr);
    } else {
      Get.find<AuthController>()
          .forgetPassword(numberWithCountryCode)
          .then((status) async {
        if (status.isSuccess) {
          Get.toNamed(RouteHelper.getVerificationRoute(numberWithCountryCode));
        } else {
          showCustomSnackBar(status.message!);
        }
      });
    }
  }
}
