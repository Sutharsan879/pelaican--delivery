import '../controller/localization_controller.dart';
import '../models/language_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/constant.dart';
import '../utils/dimensions.dart';
import '../utils/images.dart';
import '../utils/style.dart';
import '../utils/widgets/custom_button.dart';
import '../utils/widgets/custome_snack_bar.dart';
import 'home/widget/custom_app_bar.dart';

class ChooseLanguageScreen extends StatelessWidget {
  const ChooseLanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'language'.tr),
      backgroundColor: Theme.of(context).splashColor,
      body: SafeArea(
        child: GetBuilder<LocalizationController>(
            builder: (localizationController) {
              return Column(children: [
                Expanded(
                    child: Center(
                      child: Scrollbar(
                        child: SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                          child: Center(
                              child: SizedBox(
                                width: 1170,
                                child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Center(child: Image.asset(Images.logo, width: 100)),
                                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                                      Center(
                                          child: Image.asset(Images.logo_name, width: 100)),

                                      //Center(child: Text(AppConstants.APP_NAME, style: robotoMedium.copyWith(fontSize: Dimensions.FONT_SIZE_LARGE))),
                                      SizedBox(height: 30),

                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                            Dimensions.PADDING_SIZE_EXTRA_SMALL),
                                        child:
                                        Text('select_language'.tr, style: robotoMedium),
                                      ),
                                      SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL),

                                      GridView.builder(
                                        gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          childAspectRatio: (1 / 1),
                                        ),
                                        itemCount: localizationController.languages.length,
                                        physics: NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) => LanguageWidget(
                                          languageModel:
                                          localizationController.languages[index],
                                          localizationController: localizationController,
                                          index: index,
                                        ),
                                      ),
                                      SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

                                      Text('you_can_change_language'.tr,
                                          style: robotoRegular.copyWith(
                                            fontSize: Dimensions.FONT_SIZE_SMALL,
                                            color: Theme.of(context).disabledColor,
                                          )),
                                    ]),
                              )),
                        ),
                      ),
                    )),
                CustomButton(
                  buttonText: 'save'.tr,
                  width: 200,
                  height: 50,
                  fontSize: 18,
                  margin: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                  onPressed: () {
                    if (localizationController.languages.isNotEmpty &&
                        localizationController.selectedIndex != -1) {
                      localizationController.setLanguage(Locale(
                        AppConstants.languages[localizationController.selectedIndex]
                            .languageCode!,
                        AppConstants.languages[localizationController.selectedIndex]
                            .countryCode,
                      ));
                      Get.back();
                    } else {
                      showCustomSnackBar('select_a_language'.tr);
                    }
                  },
                ),
              ]);
            }),
      ),
    );
  }
}

class LanguageWidget extends StatelessWidget {
  final LanguageModel languageModel;
  final LocalizationController localizationController;
  final int index;
  const LanguageWidget({super.key, required this.languageModel, required this.localizationController, required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        localizationController.setLanguage(Locale(
          AppConstants.languages[index].languageCode!,
          AppConstants.languages[index].countryCode,
        ));
        localizationController.setSelectIndex(index);
      },
      child: Container(
        padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
        margin: EdgeInsets.all(Dimensions.PADDING_SIZE_EXTRA_SMALL),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
          boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5, spreadRadius: 1)],
        ),
        child: Stack(children: [

          Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                height: 65, width: 65,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
                  border: Border.all(color: Theme.of(context).primaryColor, width: 1),
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  languageModel.imageUrl!, width: 36, height: 36,
                  color: languageModel.languageCode == 'en' || languageModel.languageCode == 'ar'
                      ? Theme.of(context).textTheme.bodyLarge!.color : null,
                ),
              ),
              SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
              Text(languageModel.languageName!, style: robotoRegular),
            ]),
          ),

          localizationController.selectedIndex == index ? Positioned(
            top: 0, right: 0,
            child: Icon(Icons.check_circle, color: Theme.of(context).primaryColor, size: 25),
          ) : SizedBox(),

        ]),
      ),
    );
  }
}
