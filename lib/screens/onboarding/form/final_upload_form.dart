import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/widgets/custom_button.dart';
import '../../../resources/widgets/custom_date_picker.dart';
import '../../../resources/widgets/custom_logo_row.dart';
import '../../../resources/widgets/custom_textField.dart';
import '../../../resources/widgets/custom_time_picker.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/style/style.dart';
import '../../controllers/form_controller.dart';
import '../../controllers/userType_Controller.dart';
import 'form_dropdown_list_wiget.dart';

class FinalUploadForm extends StatelessWidget {
  FinalUploadForm({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final FormsController controller = Get.put(FormsController());
    final CasteController casteController = Get.put(CasteController());
    final CommunityController communityController =
        Get.put(CommunityController());
    final ReligionController dropdownController = Get.put(ReligionController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();
    //userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,

    return SafeArea(
      child: Obx((){
        return Scaffold(
          backgroundColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomLogoRow(showBackArrow: false),
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text("Other details",
                      style: getBoldStyle24(color: AppColor.whiteColor),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      AppStrings.otherDetailsText,
                      style: getRegularStyle16(color: AppColor.whiteColor),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Caste*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: CasteDropdownListWidget(),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Community*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: CommunityDropdownWidget(),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Date of birth*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: CustomDatePickerWidget(),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Time of birth*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: CustomTimePickerWidget(
                  pickerColor: userTypeController.userType.value == "Exclusive"
                      ? AppColor.primaryColor
                      : AppColor.secondaryColor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Religion*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: ReligionDropdownWidget(),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Place of birth*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              CustomTextField(
                borderColor: AppColor.inactiveColor,
                backgroundColor: AppColor.inactiveColor,
                textColor: Colors.white,
                hintColor: Colors.white,
                height: 50,
                hintText: "Place of birth",
                isMultiline: false,
                controller: controller.placeOfBirthController.value,
                errorText: controller.fieldError,
                validator: (value) => controller.validateField(value),
              ),
              const SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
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
                          label: "Finish",
                          onPressed: () {
                            controller.addOtherDetails();
                          },
                          isLoading: controller.isLoading.value,
                          backgroundColor: AppColor.activeColor,
                          textColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
            ],
          ),
        );
      }),
    );
  }
}
