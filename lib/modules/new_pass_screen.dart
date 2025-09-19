import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/profile_model.dart';
import '../utils/dimensions.dart';
import '../utils/images.dart';
import '../utils/route_helper.dart';
import '../utils/style.dart';
import '../utils/widgets/custom_text_field.dart';
import '../utils/widgets/custom_button.dart';
import '../utils/widgets/custome_snack_bar.dart';
import '/../controller/auth_controller.dart';
import 'home/widget/custom_app_bar.dart';

class NewPassScreen extends StatefulWidget {
  final String resetToken;
  final String number;
  final bool fromPasswordChange;
  NewPassScreen(
      {required this.resetToken,
      required this.number,
      required this.fromPasswordChange});

  @override
  State<NewPassScreen> createState() => _NewPassScreenState();
}

class _NewPassScreenState extends State<NewPassScreen> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final FocusNode _newPasswordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();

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
                          SizedBox(height: 50,),
                          Image(image: AssetImage(Images.logo_name),height: 60,width: 200,color: Colors.white,),
                          Text(widget.fromPasswordChange
                              ? 'change_password'.tr
                              : 'reset_password'.tr,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18,color: Colors.white70),)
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
                          SizedBox(height: 30,),
                          Padding(
                            padding: EdgeInsets.all(20),
                            child: Text('enter_new_password'.tr,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                              ), textAlign: TextAlign.center,),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10,top: 20,bottom: 10),
                            child: Text('new_password'.tr,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15),),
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
                              hintText: 'new_password'.tr,
                              controller: _newPasswordController,
                              focusNode: _newPasswordFocus,
                              nextFocus: _confirmPasswordFocus,
                              inputType: TextInputType.visiblePassword,
                              prefixIcon: Images.lock,
                              isPassword: true,
                              divider: false,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10,top: 20,bottom: 10),
                            child: Text('confirm_password'.tr,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15),),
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
                            child:  CustomTextField(
                              hintText: 'confirm_password'.tr,
                              controller: _confirmPasswordController,
                              focusNode: _confirmPasswordFocus,
                              inputAction: TextInputAction.done,
                              inputType: TextInputType.visiblePassword,
                              prefixIcon: Images.lock,
                              isPassword: true,
                              onSubmit: (text) =>
                              GetPlatform.isWeb ? _resetPassword() : null,
                            ),
                          ),
                          SizedBox(height: 30),
                          GetBuilder<AuthController>(builder: (authController) {
                            return !authController.isLoading
                                ? Padding(
                                  padding: const EdgeInsets.only(left: 10,right: 10,top: 15),
                                  child: CustomButton(
                                                                buttonText: 'done'.tr,
                                                                onPressed: () => _resetPassword(),
                                                              ),
                                )
                                : Center(child: CircularProgressIndicator());
                          }),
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

  void _resetPassword() {
    String password = _newPasswordController.text.trim();
    String confirmPassword = _confirmPasswordController.text.trim();
    if (password.isEmpty) {
      showCustomSnackBar('enter_password'.tr);
    } else if (password.length < 6) {
      showCustomSnackBar('password_should_be'.tr);
    } else if (password != confirmPassword) {
      showCustomSnackBar('password_does_not_matched'.tr);
    } else {
      if (widget.fromPasswordChange) {
        ProfileModel? user = Get.find<AuthController>().profileModel;
        Get.find<AuthController>().changePassword(user!, password);
      } else {
        Get.find<AuthController>()
            .resetPassword(widget.resetToken, '+${widget.number.trim()}',
                password, confirmPassword)
            .then((value) {
          if (value.isSuccess) {
            Get.find<AuthController>()
                .login('+${widget.number.trim()}', password)
                .then((value) async {
              Get.offAllNamed(RouteHelper.getInitialRoute());
            });
          } else {
            showCustomSnackBar(value.message!);
          }
        });
      }
    }
  }
}
