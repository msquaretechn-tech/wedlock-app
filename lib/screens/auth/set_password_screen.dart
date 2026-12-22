import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../resources/strings/app_strings.dart';
import '../../app/app_size_config.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/custom_button.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../../resources/widgets/custom_textField.dart';
import '../../screens/controllers/auth_controller.dart';
import '../../resources/style/style.dart';
import '../controllers/userType_Controller.dart';

class SetPasswordScreen extends StatelessWidget {
  const SetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
   /* Future.microtask(() {
      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: AppColor.secondaryColor,
        statusBarIconBrightness: Brightness.light,
      ));
    });*/
    AppSizes().init(context);
    final UserTypeController userTypeController = Get.put(UserTypeController());
    final AuthController controller = Get.put(AuthController());
    return Obx((){
        return Scaffold(
          backgroundColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
          // Shrink above the keyboard so the list can scroll the focused field into view.
          resizeToAvoidBottomInset: true,
          body: SafeArea(child: Column(
            children: [
              Expanded(child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CustomLogoRow(showBackArrow: false),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          AppStrings.createAccount,
                          style: getBoldStyle24(color: AppColor.whiteColor),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          AppStrings.freeTrial,
                          style: getRegularStyle16(color: AppColor.whiteColor),
                        ),
                      ),

                      SizedBox(height:AppSizes.blockSizeVertical*4),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(AppStrings.password,style: getMediumStyle16(color: AppColor.activeColor),),
                      ),
                      CustomTextField(
                        isPassword: true,
                        height: 50,
                        hintText: AppStrings.password,
                        isMultiline: false,
                        controller: controller.passwordController,
                        errorText: controller.passwordError,
                        validator: (value) => controller.validatePassword(value),
                      ),
                      SizedBox(height: AppSizes.blockSizeVertical*1),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Confirm password",style: getMediumStyle16(color: AppColor.activeColor),),
                      ),
                      CustomTextField(
                        isPassword: true,
                        height: 50,
                        hintText: AppStrings.confirmPassword,
                        isMultiline: false,
                        controller: controller.confirmPasswordController,
                        errorText: controller.confirmPasswordError,
                        validator: (value) => controller.validatePassword(value),
                      ),
                    ],
                  ),
                ],
              )),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        label: AppStrings.back,
                        onPressed: () {
                          Get.back();
                        },
                        backgroundColor: Colors.transparent,
                        textColor: AppColor.whiteColor,
                        borderColor: AppColor.whiteColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Obx(() => CustomButton(
                            label: AppStrings.continuee,
                            isLoading: controller.isLoading.value,
                            onPressed: () {
                              controller.setPassword();
                            },
                            backgroundColor:
                                AppColor.activeColor,
                            textColor: userTypeController.userType == "Exclusive"
                                ? AppColor.primaryColor
                                : AppColor.secondaryColor,
                          )),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0,right: 8,top: 8,bottom: 30),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    const Text(AppStrings.alreadyHaveAccount,style: TextStyle(
                        color: AppColor.whiteColor ,fontSize: 16
                    ),),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4.0, vertical: 8.0),
                      child: InkWell(
                        onTap: (){
                          Get.toNamed(RouteName.loginScreen);
                        },
                        child:  const Text(AppStrings.loginNow,style: TextStyle(
                            fontSize: 15,
                            color: AppColor.whiteColor,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColor.whiteColor
                        ),),
                      ),
                    )
                  ],
                ),
              )
            ],
          )),
        );
      });
  }
}
