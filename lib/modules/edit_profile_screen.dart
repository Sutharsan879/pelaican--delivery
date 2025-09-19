import 'dart:io';
import '../../../modules/widget/profile_bg_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';
import '../controller/splash_controller.dart';
import '../models/profile_model.dart';
import '../utils/dimensions.dart';
import '../utils/images.dart';
import '../utils/style.dart';
import '../utils/widgets/custom_text_field.dart';
import '../utils/widgets/custom_button.dart';
import '../utils/widgets/custome_snack_bar.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final FocusNode _firstNameFocus = FocusNode();
  final FocusNode _lastNameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if (Get.find<AuthController>().profileModel == null) {
      Get.find<AuthController>().getProfile();
    }
    Get.find<AuthController>().initData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: GetBuilder<AuthController>(builder: (authController) {
        if (authController.profileModel != null &&
            _firstNameController.text.isEmpty) {
          _firstNameController.text = authController.profileModel!.fName ?? '';
          _lastNameController.text = authController.profileModel!.lName ?? '';
          _phoneController.text = authController.profileModel!.phone ?? '';
          _emailController.text = authController.profileModel!.email ?? '';
        }

        return authController.profileModel != null
            ? ProfileBgWidget(
                backButton: true,
                mainWidget: Column(children: [
                  Expanded(
                      child: Scrollbar(
                          child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                    child: Center(
                        child: SizedBox(
                            width: 1170,
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 50, bottom: 50),
                                    child: Center(
                                        child: Stack(children: [
                                      ClipOval(
                                          child: authController.pickedFile !=
                                                  null
                                              ? GetPlatform.isWeb
                                                  ? Image.network(
                                                      authController
                                                          .pickedFile!.path,
                                                      width: 100,
                                                      height: 100,
                                                      fit: BoxFit.cover,
                                                    )
                                                  : Image.file(
                                                      File(authController
                                                          .pickedFile!.path),
                                                      width: 100,
                                                      height: 100,
                                                      fit: BoxFit.cover,
                                                    )
                                              : FadeInImage.assetNetwork(
                                                  placeholder:
                                                      Images.placeholder,
                                                  image:
                                                      '${Get.find<SplashController>().configModel!.baseUrls.deliveryManImageUrl}/${authController.profileModel!.image}',
                                                  height: 100,
                                                  width: 100,
                                                  fit: BoxFit.cover,
                                                  imageErrorBuilder:
                                                      (c, o, s) => Image.asset(
                                                          Images.placeholder,
                                                          height: 100,
                                                          width: 100,
                                                          fit: BoxFit.cover),
                                                )),
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        top: 0,
                                        left: 0,
                                        child: InkWell(
                                          onTap: () =>
                                              authController.pickImage(),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  Colors.black.withOpacity(0.3),
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  width: 1,
                                                  color: Theme.of(context)
                                                      .primaryColor),
                                            ),
                                            child: Container(
                                              margin: const EdgeInsets.all(25),
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    width: 2,
                                                    color: Colors.white),
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(Icons.camera_alt,
                                                  color: Colors.white),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ])),
                                  ),
                                  Text(
                                    'first_name'.tr,
                                    style: robotoRegular.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(
                                      height:
                                        10),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.shade300,
                                          blurRadius: 2,
                                          spreadRadius: 2,
                                          offset: const Offset(0, 2)
                                        )
                                      ]
                                    ),
                                    child: CustomTextField(
                                      hintText: 'first_name'.tr,
                                      controller: _firstNameController,
                                      focusNode: _firstNameFocus,
                                      nextFocus: _lastNameFocus,
                                      inputType: TextInputType.name,
                                      capitalization: TextCapitalization.words,
                                      prefixIcon: Images.user,
                                      divider: false,
                                    ),
                                  ),
                                  const SizedBox(
                                      height: Dimensions.PADDING_SIZE_LARGE),
                                  Text(
                                    'last_name'.tr,
                                    style: robotoRegular.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(
                                      height:
                                      10),
                                  Container(
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                              color: Colors.grey.shade300,
                                              blurRadius: 2,
                                              spreadRadius: 2,
                                              offset: const Offset(0, 2)
                                          )
                                        ]
                                    ),
                                    child: CustomTextField(
                                      hintText: 'last_name'.tr,
                                      controller: _lastNameController,
                                      focusNode: _lastNameFocus,
                                      nextFocus: _emailFocus,
                                      inputType: TextInputType.name,
                                      capitalization: TextCapitalization.words,
                                      prefixIcon: Images.user,
                                      divider: false,
                                    ),
                                  ),
                                  const SizedBox(
                                      height: Dimensions.PADDING_SIZE_LARGE),
                                  Text(
                                    'email'.tr,
                                    style: robotoRegular.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(
                                      height:
                                      10),
                                  Container(
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                              color: Colors.grey.shade300,
                                              blurRadius: 2,
                                              spreadRadius: 2,
                                              offset: const Offset(0, 2)
                                          )
                                        ]
                                    ),
                                    child: CustomTextField(
                                      hintText: 'email'.tr,
                                      controller: _emailController,
                                      focusNode: _emailFocus,
                                      nextFocus: _phoneFocus,
                                      inputType: TextInputType.emailAddress,
                                      prefixIcon: Images.mail,
                                      divider: true,
                                    ),
                                  ),
                                  const SizedBox(
                                      height: Dimensions.PADDING_SIZE_LARGE),
                                  Row(children: [
                                    Text(
                                      'phone'.tr,
                                      style: robotoRegular.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    const SizedBox(
                                        width: Dimensions
                                            .PADDING_SIZE_EXTRA_SMALL),
                                    Text('(${'non_changeable'.tr})',
                                        style: robotoRegular.copyWith(
                                          fontSize:
                                              Dimensions.FONT_SIZE_EXTRA_SMALL,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .error,
                                        )),
                                  ]),
                                  const SizedBox(
                                      height:
                                      10),
                                  Container(
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                              color: Colors.grey.shade300,
                                              blurRadius: 2,
                                              spreadRadius: 2,
                                              offset: const Offset(0, 2)
                                          )
                                        ]
                                    ),
                                    child: CustomTextField(
                                      hintText: 'phone'.tr,
                                      controller: _phoneController,
                                      focusNode: _phoneFocus,
                                      inputType: TextInputType.phone,
                                      prefixIcon: Images.call,
                                      divider: true,
                                    ),
                                  )
                                ]))),
                  ))),
                  !authController.isLoading
                      ? CustomButton(
                          onPressed: () => _updateProfile(authController),
                          margin: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                          buttonText: 'update'.tr,
                        )
                      : const Center(child: CircularProgressIndicator()),
                ]),
              )
            : const Center(child: CircularProgressIndicator());
      }),
    );
  }

  void _updateProfile(AuthController authController) async {
    String firstName = _firstNameController.text.trim();
    String lastName = _lastNameController.text.trim();
    String email = _emailController.text.trim();
    String phoneNumber = _phoneController.text.trim();
    if (authController.profileModel!.fName == firstName &&
        authController.profileModel!.lName == lastName &&
        authController.profileModel!.phone == phoneNumber &&
        authController.profileModel!.email == _emailController.text &&
        authController.pickedFile == null) {
      showCustomSnackBar('change_something_to_update'.tr);
    } else if (firstName.isEmpty) {
      showCustomSnackBar('enter_your_first_name'.tr);
    } else if (lastName.isEmpty) {
      showCustomSnackBar('enter_your_last_name'.tr);
    } else if (email.isEmpty) {
      showCustomSnackBar('enter_email_address'.tr);
    } else if (!GetUtils.isEmail(email)) {
      showCustomSnackBar('enter_a_valid_email_address'.tr);
    } else if (phoneNumber.isEmpty) {
      showCustomSnackBar('enter_phone_number'.tr);
    } else if (phoneNumber.length < 6) {
      showCustomSnackBar('enter_a_valid_phone_number'.tr);
    } else {
      ProfileModel updatedUser = ProfileModel(
          fName: firstName, lName: lastName, email: email, phone: phoneNumber);
      bool isSuccess = await authController.updateUserInfo(
          updatedUser, Get.find<AuthController>().getUserToken());
      if (isSuccess) {
        authController.getProfile();
      }
    }
  }
}
