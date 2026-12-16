import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/strings/app_strings.dart';
import '../../app/app_size_config.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/custom_button.dart';
import '../../resources/style/style.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../controllers/userType_Controller.dart';

class OtpVerificationSuccessScreen extends StatelessWidget {
  const OtpVerificationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final UserTypeController userTypeController = Get.put(UserTypeController());
    return SafeArea(
      child: Obx((){
        return Scaffold(
          backgroundColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CustomLogoRow(),
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Center(
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        ImageAssets.circleWavyCheck),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(AppStrings.profileCreateSuccessfully,
                              style: getBoldStyle(
                                color: AppColor.whiteColor,
                                fontSize: 21,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0, right: 10),
                            child: Text(AppStrings.enterCode,
                              style: getMediumStyle16(color: AppColor.whiteColor),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0, right: 8, bottom: 30),
                  child: CustomButton(
                    width: AppSizes.blockSizeHorizontal * 95,
                    label: AppStrings.clickToContinue,
                    onPressed: () {
                      Get.toNamed(RouteName.personalDetailsFormScreen);
                    },
                    backgroundColor: AppColor.activeColor,
                    textColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
