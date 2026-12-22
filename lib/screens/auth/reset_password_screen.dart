import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/widgets/custom_button.dart';
import '../../resources/widgets/custom_textField.dart';
import '../../screens/controllers/auth_controller.dart';
import '../../app/app_size_config.dart';
import '../../resources/style/style.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../controllers/userType_Controller.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController controller = Get.put(AuthController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    AppSizes().init(context);

    return Obx((){
          return Scaffold(
              backgroundColor: userTypeController.userType.value == "Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
              resizeToAvoidBottomInset: false,
              body: SafeArea(child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const CustomLogoRow(showBackArrow: false),
                            const SizedBox(
                              height: 20,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                AppStrings.resetPassword,
                                style: getBoldStyle24(color: AppColor.whiteColor),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 10.0,
                                right: 10,
                              ),
                              child: Text(AppStrings.thisBlogPost,
                                style:
                                getRegularStyle16(color: AppColor.whiteColor),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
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
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16, bottom: 30),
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
                            label: AppStrings.sendEmail,
                            onPressed: () {
                              controller.forgotPassword();
                            },
                            isLoading: controller.isLoading.value,
                            backgroundColor: AppColor.activeColor,
                            textColor: userTypeController.userType.value == "Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                          )),
                        ),
                      ],
                    ),
                  ),
                ],
              )));
        });
  }
}
