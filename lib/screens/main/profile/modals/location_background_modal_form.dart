import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_size_config.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/data/wedlock_visa_options.dart';
import '../../../../resources/data/location_data.dart';
import '../../../../resources/widgets/search_selection_sheet.dart';
import '../../../../resources/widgets/profile_picker_field.dart';
import '../../../../utils/utils.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_button.dart';
import '../../../../resources/widgets/reusable_dropdown_list_widget.dart';
import '../../../../resources/widgets/reusable_text_field.dart';
import '../../../controllers/my_details_controller.dart';
import '../../../controllers/userType_Controller.dart';

class LocationBackgroundModalForm extends StatelessWidget {
  const LocationBackgroundModalForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final MyDetailsController myDetailsController =
        Get.put(MyDetailsController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    Color editColor = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;

    return AlertDialog(
      scrollable: true,
      insetPadding: const EdgeInsets.all(8),
      backgroundColor: AppColor.whiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
                AppStrings.locationBackground,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color:editColor,
                ),
              ),
              GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: const Icon(Icons.clear))
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.country,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          Obx(() {
            final String country = myDetailsController.selectedProfileCountry.value;
            return ProfilePickerField(
              hintText: AppStrings.country,
              value: country,
              onTap: () => showSearchSelectionSheet(
                context: context,
                title: "Select Country",
                items: LocationData.allCountries,
                selectedValue: country,
                onSelected: myDetailsController.setProfileCountry,
              ),
            );
          }),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.state,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          Obx(() {
            final String country = myDetailsController.selectedProfileCountry.value;
            final String state = myDetailsController.selectedProfileState.value;
            return ProfilePickerField(
              hintText: AppStrings.state,
              value: state,
              onTap: () {
                if (country.isEmpty) {
                  Utils.snackBar("Select Country", "Please select a country first.");
                  return;
                }
                showSearchSelectionSheet(
                  context: context,
                  title: "Select State / Province",
                  items: LocationData.getStatesForCountry(country),
                  selectedValue: state,
                  allowCustomInput: true,
                  onSelected: (v) =>
                      myDetailsController.selectedProfileState.value = v,
                );
              },
            );
          }),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.currentLocation,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          ReusableTextFieldWidget(
            borderColor: Colors.grey,
            height: 40,
            hintText: AppStrings.enterCurrentLocations,
            isMultiline: false,
            controller: myDetailsController.currentLocationController,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.cityOfResidence,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          ReusableTextFieldWidget(
            borderColor: Colors.grey,
            height: 40,
            hintText: AppStrings.enterCityOfresidence,
            isMultiline: false,
            controller: myDetailsController.cityOfResidenceController,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.nationality,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.nationalityList,
                selectedValue: myDetailsController.selectedNationality,
                hintText: AppStrings.nationality,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.cityzenship,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.citizenshipList,
                selectedValue: myDetailsController.selectedCityzenship,
                hintText: AppStrings.cityzenship,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          // Hidden for Australian / New Zealand citizens, who have no visa
          // status (patch kit section 06).
          Obx(() {
            if (visaStatusImpliedByCitizenship(
                    myDetailsController.selectedCityzenship.value) !=
                null) {
              return const SizedBox.shrink();
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, bottom: 8),
                  child: Text(
                    AppStrings.residencyVisaStatus,
                    style: getMediumStyle(color: WedlockPalette.gray700),
                  ),
                ),
                SizedBox(
                    height: 40,
                    width: AppSizes.blockSizeHorizontal * 90,
                    child: ReusableDropdownListWidget(
                      items: myDetailsController.residencyVisaStatusOptions,
                      selectedValue:
                          myDetailsController.selectedResidencyVisaStatus,
                      hintText: AppStrings.residencyVisaStatus,
                      onChanged: (value) {},
                      hintColor: Colors.black38,
                      dropDownColor: Colors.black,
                      borderColor: Colors.grey,
                      iconColor: Colors.grey,
                    )),
              ],
            );
          }),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              CustomButton(
                fontSize: 12,
                width: AppSizes.blockSizeHorizontal * 40,
                height: 40,
                borderColor: Colors.grey,
                label: AppStrings.cancel,
                onPressed: () {
                  Navigator.pop(context);
                },
                backgroundColor: AppColor.activeColor,
                textColor: AppColor.blackColor,
              ),
              SizedBox(
                width: 5,
              ),
              Obx(
                () => CustomButton(
                  width: AppSizes.blockSizeHorizontal * 40,
                  fontSize: 12,
                  height: 40,
                  borderColor: editColor,
                  label: AppStrings.save,
                  isLoading: myDetailsController.isLoading.value,
                  onPressed: () {
                    myDetailsController.updatesLocationBackground();
                    Navigator.pop(context);
                  },
                  backgroundColor: editColor,
                  textColor: AppColor.whiteColor,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

void locationBackgroundModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return LocationBackgroundModalForm();
    },
  );
}
