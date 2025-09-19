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
      appBar: CustomAppBar(
          title: widget.fromPasswordChange
              ? 'change_password'.tr
              : 'reset_password'.tr),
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
                            child: Column(children: [
                              Image.asset(Images.change_pw, height: 250),
                              Text('enter_new_password'.tr,
                                  style: robotoRegular, textAlign: TextAlign.center),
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
                                  CustomTextField(
                                    hintText: 'new_password'.tr,
                                    controller: _newPasswordController,
                                    focusNode: _newPasswordFocus,
                                    nextFocus: _confirmPasswordFocus,
                                    inputType: TextInputType.visiblePassword,
                                    prefixIcon: Images.lock,
                                    isPassword: true,
                                    divider: true,
                                  ),
                                  CustomTextField(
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
                                ]),
                              ),
                              SizedBox(height: 30),
                              GetBuilder<AuthController>(builder: (authController) {
                                return !authController.isLoading
                                    ? CustomButton(
                                  buttonText: 'done'.tr,
                                  onPressed: () => _resetPassword(),
                                )
                                    : Center(child: CircularProgressIndicator());
                              }),
                            ]))),
                  )))),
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
