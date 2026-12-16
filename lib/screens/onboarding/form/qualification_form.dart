import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/screens/onboarding/form/form_dropdown_list_wiget.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/widgets/custom_button.dart';
import '../../../resources/widgets/custom_logo_row.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/style/style.dart';
import '../../../resources/widgets/custom_dropdown_list_widget.dart';
import '../../../resources/widgets/custom_textField.dart';
import '../../controllers/drop_down_controller.dart';
import '../../controllers/form_controller.dart';
import '../../controllers/userType_Controller.dart';

class QualificationDetailsFormScreen extends StatelessWidget {
  const QualificationDetailsFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);

    final FormsController controller = Get.put(FormsController());
    final IncomeController incomeController = Get.put(IncomeController());
    final FormQualificationController formQualificationController = Get.put(FormQualificationController());
    final FormWorkingStatusController formWorkingStatusController = Get.put(FormWorkingStatusController());
    final FormOccupationController formOccupationController = Get.put(FormOccupationController());


    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();
    return SafeArea(
      child: Obx((){
        return Scaffold(
            backgroundColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
            resizeToAvoidBottomInset: false,
            body: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      const CustomLogoRow(showBackArrow: false),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          AppStrings.Yourqualificationsdetails,
                          style: getBoldStyle24(color: AppColor.whiteColor),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(AppStrings.qualificationScreenHeading,
                          style: getRegularStyle16(color: AppColor.whiteColor),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Highest qualification*",
                          style: getMediumStyle16(color: AppColor.activeColor),
                        ),
                      ),
                      Padding(
                        padding:
                        const EdgeInsets.only(left: 8.0, right: 8, bottom: 8),
                        child: SizedBox(
                          width: AppSizes.blockSizeHorizontal * 98,
                          child: FormQualificationDropdownWidget(
                            defaultValue: "Highest qualification",
                            controller: formQualificationController,
                            borderColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor, // Customize border color if needed
                            iconColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,// Customize icon color if needed
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Current working status*",
                          style: getMediumStyle16(color: AppColor.activeColor),
                        ),
                      ),
                      Padding(
                        padding:
                        const EdgeInsets.only(left: 8.0, right: 8, bottom: 8),
                        child: SizedBox(
                          width: AppSizes.blockSizeHorizontal * 98,
                          child: FormWorkingStatusDropdownWidget(
                            defaultValue: "Current working status",
                            controller: formWorkingStatusController,
                            borderColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor, // Customize border color if needed
                            iconColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,// Customize icon color if needed
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Occupation*",
                          style: getMediumStyle16(color: AppColor.activeColor),
                        ),
                      ),
                      Padding(
                        padding:
                        const EdgeInsets.only(left: 8.0, right: 8, bottom: 8),
                        child: SizedBox(
                          width: AppSizes.blockSizeHorizontal * 98,
                          child: FormOccupationDropdownWidget(
                            defaultValue: "Occupation",
                            controller: formOccupationController,
                            borderColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor, // Customize border color if needed
                            iconColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,// Customize icon color if needed
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Income*",
                          style: getMediumStyle16(color: AppColor.activeColor),
                        ),
                      ),
                      Padding(
                        padding:
                        const EdgeInsets.only(left: 8.0, right: 8, bottom: 8),
                        child: SizedBox(
                          width: AppSizes.blockSizeHorizontal * 98,
                          child: IncomeDropdownListWidget(
                            defaultValue: "Income",
                            incomeController: incomeController,
                            borderColor:userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor, // Customize border color if needed
                            iconColor:userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor, // Customize icon color if needed
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                    padding:
                    const EdgeInsets.only(left: 16.0, right: 16, bottom: 30),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            label: AppStrings.back,
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            backgroundColor: Colors.transparent,
                            borderColor: AppColor.whiteColor,
                            textColor: AppColor.whiteColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Obx(
                                () => CustomButton(
                              label: AppStrings.continuee,
                              onPressed: () {
                                controller.addQualificationDetails();
                              },
                              isLoading: controller.isLoading.value,
                              backgroundColor: AppColor.activeColor,
                              textColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                            ),
                          ),
                        ),
                      ],
                    )),
              ],
            ));
      }),
    );
  }
}
