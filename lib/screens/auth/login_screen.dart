import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/custom_button.dart';
import '../../screens/controllers/auth_controller.dart';
import '../../app/app_size_config.dart';
import '../../resources/style/style.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../../resources/widgets/custom_textField.dart';
import '../controllers/userType_Controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    /*SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColor.secondaryColor,
      statusBarIconBrightness: Brightness.light,
    ));*/
    final AuthController controller = Get.put(AuthController());
    final UserTypeController userTypeController = Get.put(UserTypeController());

    return Obx((){
        return Scaffold(
          backgroundColor: userTypeController.userType.value == "Exclusive" ? AppColor.primaryColor : AppColor.secondaryColor,
          resizeToAvoidBottomInset: true,
          body: SafeArea(child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLogoRow(showBackArrow: false),
                        SizedBox(
                          height: AppSizes.blockSizeVertical * 4,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            AppStrings.welcomeBack,
                            style: getBoldStyle24(color: AppColor.whiteColor),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 10.0,
                            right: 10,
                          ),
                          child: Text(
                            AppStrings.pleaseEnterEmailPassword,
                            style: getRegularStyle16(color: AppColor.whiteColor),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: AppSizes.blockSizeVertical * 4,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8, top: 8, bottom: 8),
                      child: Text(
                        AppStrings.email,
                        style: getMediumStyle16(color: AppColor.activeColor),
                      ),
                    ),
                    CustomTextField(
                      height: 50,
                      hintText: AppStrings.enterYourEmail,
                      isMultiline: false,
                      controller: controller.emailController,
                      errorText: controller.emailError,
                      validator: (value) => controller.validateEmail(value),
                    ),
                    SizedBox(
                      height: AppSizes.blockSizeVertical * 1,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8, top: 8, bottom: 8),
                      child: Text(
                        AppStrings.password,
                        style: getMediumStyle16(color: AppColor.activeColor),
                      ),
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
                    Padding(
                      padding: EdgeInsets.only(
                          top: AppSizes.blockSizeVertical * 2, right: 16),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: () {
                            Get.toNamed(RouteName.resetPasswordScreen);
                          },
                          child: const Text(
                            AppStrings.forgotPassword,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColor.whiteColor,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        label: AppStrings.back,
                        onPressed: () => Navigator.of(context).maybePop(),
                        backgroundColor: Colors.transparent,
                        borderColor: AppColor.whiteColor,
                        textColor: AppColor.whiteColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Obx(() => CustomButton(
                        label: AppStrings.continuee,
                        onPressed: () {
                          controller.login();
                        },
                        isLoading: controller.isLoading.value,
                        backgroundColor: AppColor.activeColor,
                        textColor: userTypeController.userType.value == "Exclusive" ? AppColor.primaryColor : AppColor.secondaryColor,
                      )),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 8.0, right: 8, top: 8, bottom: 30),
                // Wrap so the link drops to a second line instead of running off the screen.
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    const Text(
                      AppStrings.dontHaveAnAccount,
                      style: TextStyle(color: AppColor.whiteColor, fontSize: 16),
                    ),
                    InkWell(
                      onTap: () {
                        Get.toNamed(RouteName.onboardingScreen);
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          AppStrings.createNow,
                          style: TextStyle(
                              fontSize: 16,
                              color: AppColor.whiteColor,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColor.whiteColor),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          )),
        );
      });
  }
}
