import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/screens/onboarding/form/form_dropdown_list_wiget.dart';
import '../../main/profile/widgets/country_codes.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/widgets/custom_button.dart';
import '../../../resources/widgets/custom_logo_row.dart';
import '../../../resources/style/style.dart';
import '../../../resources/widgets/custom_textField.dart';
import '../../controllers/form_controller.dart';
import '../../controllers/userType_Controller.dart';

class PersonalDetailsFormScreen extends StatelessWidget {
  const PersonalDetailsFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final FormsController controller = Get.put(FormsController());
    final FormNosOfChildrenController nosOfChildrenController =
    Get.put(FormNosOfChildrenController());
    final FormMaritalStatusController maritalStatusController =
    Get.put(FormMaritalStatusController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();

    return SafeArea(
      child:Obx((){
        return  Scaffold(
          backgroundColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
                    child: Text(
                      AppStrings.addYourPersonalDetails,
                      style: getBoldStyle24(color: AppColor.whiteColor),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(AppStrings.personalDetailsScreenHeading,
                      style: getRegularStyle16(color: AppColor.whiteColor),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "First name*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              CustomTextField(
                height: 50,
                hintText: "First name",
                isMultiline: false,
                controller: controller.firstNameController.value,
                errorText: controller.fieldError,
                validator: (value) => controller.validateField(value),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Last name*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              CustomTextField(
                height: 50,
                hintText: "Last name",
                isMultiline: false,
                controller: controller.lastNameController.value,
                errorText: controller.fieldError,
                validator: (value) => controller.validateField(value),
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Display name*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              CustomTextField(
                height: 50,
                hintText: "Display name",
                isMultiline: false,
                controller: controller.displayNameController.value,
                errorText: controller.fieldError,
                validator: (value) => controller.validateField(value),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Mobile number*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: WedlockPalette.white85,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Obx(() => DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: controller.selectedDialCode.value,
                                  isDense: true,
                                  dropdownColor: Colors.white,
                                  selectedItemBuilder: (_) => [
                                    for (final c in kCountryCodes)
                                      Center(
                                        child: Text(
                                          c.label,
                                          style: const TextStyle(
                                            fontSize: 15,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ),
                                  ],
                                  items: [
                                    for (final c in kCountryCodes)
                                      DropdownMenuItem<String>(
                                        value: c.dial,
                                        child: Text(
                                          '${c.flag} ${c.name} (${c.dial})',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ),
                                  ],
                                  onChanged: (val) {
                                    if (val != null) {
                                      controller.selectedDialCode.value = val;
                                    }
                                  },
                                ),
                              )),
                          Container(
                            height: 24,
                            width: 1,
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            color: Colors.black26,
                          ),
                          Expanded(
                            child: TextFormField(
                              controller:
                                  controller.contactNumberController.value,
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(15),
                              ],
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.black87,
                              ),
                              decoration: const InputDecoration(
                                hintText: "Mobile number",
                                hintStyle: TextStyle(color: Colors.black38),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                              onChanged: controller.validateContactNumber,
                              validator: (value) {
                                controller.validateContactNumber(value ?? '');
                                return controller
                                        .contactNumberError.value.isNotEmpty
                                    ? controller.contactNumberError.value
                                    : null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Obx(() => controller.contactNumberError.value.isNotEmpty
                        ? Padding(
                            padding: const EdgeInsets.only(top: 4, left: 4),
                            child: Text(
                              controller.contactNumberError.value,
                              style: const TextStyle(
                                color: Colors.amberAccent,
                                fontSize: 12,
                              ),
                            ),
                          )
                        : const SizedBox.shrink()),
                  ],
                ),
              ),


              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Marital status*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: FormMaritalStatusDropdownWidget(),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Number of children*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: FormNosOfChildrenDropdownWidget(),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "About yourself*",
                  style: getMediumStyle16(color: AppColor.activeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: CustomTextField1(
                  height: 100,
                  hintText: AppStrings.description,
                  isMultiline: true,
                  controller: controller.aboutYourSelfController.value,
                  errorText: controller.fieldError,
                  validator: (value) => controller.validateField(value),
                ),
              ),
              SizedBox(
                height: AppSizes.blockSizeVertical * 4,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8.0, left: 8, bottom: 30),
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
                      child: Obx(() => CustomButton(
                        label: "Continue",
                        onPressed: () {
                          controller.addPersonalDetails();
                        },
                        isLoading: controller.isLoading.value,
                        backgroundColor: AppColor.activeColor,
                        textColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                      )),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
