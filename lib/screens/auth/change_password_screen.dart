import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../resources/strings/app_strings.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/widgets/custom_button.dart';
import '../../screens/controllers/auth_controller.dart';
import '../../app/app_size_config.dart';
import '../../resources/style/style.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../../resources/widgets/custom_textField.dart';
import '../controllers/userType_Controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final AuthController controller = Get.put(AuthController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    return SafeArea(
        child: Obx((){
          return Scaffold(
              backgroundColor: userTypeController.userType.value == "Exclusive"
                  ? AppColor.primaryColor
                  : AppColor.secondaryColor,
              resizeToAvoidBottomInset: false,
              body: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const CustomLogoRow(),
                            const SizedBox(
                              height: 20,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                AppStrings.changePassword,
                                style: getBoldStyle24(color: AppColor.whiteColor),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 10.0,
                                right: 10,
                              ),
                              child: Text(AppStrings.changePasswordHeading,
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
                            AppStrings.newPassword,
                            style: getMediumStyle16(color: AppColor.activeColor),
                          ),
                        ),
                        CustomTextField(
                          isPassword: true,
                          height: 50,
                          hintText: AppStrings.newPassword,
                          isMultiline: false,
                          controller: controller.passwordController,
                          errorText: controller.passwordError,
                          validator: (value) =>
                              controller.validatePassword(value),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            AppStrings.confirmPassword,
                            style: getMediumStyle16(color: AppColor.activeColor),
                          ),
                        ),
                        CustomTextField(
                          isPassword: true,
                          height: 50,
                          hintText: AppStrings.confirmPassword,
                          isMultiline: false,
                          controller: controller.confirmPasswordController,
                          errorText: controller.passwordError,
                          validator: (value) =>
                              controller.validatePassword(value),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.only(left: 8.0, right: 8, bottom: 30),
                    child: Obx(() => CustomButton(
                      width: AppSizes.blockSizeHorizontal * 88,
                      label: AppStrings.continuee,
                      onPressed: () {
                        controller.resetPassword();
                      },
                      isLoading: controller.isLoading.value,
                      backgroundColor:
                      AppColor.activeColor,
                      textColor: userTypeController.userType.value == "Exclusive"
                          ? AppColor.primaryColor
                          : AppColor.secondaryColor,
                    )),
                  ),
                ],
              ));
        })
        );
  }
}
