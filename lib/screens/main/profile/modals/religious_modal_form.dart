import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../app/app_size_config.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_button.dart';
import '../../../../resources/widgets/reusable_dropdown_list_widget.dart';
import '../../../../resources/widgets/reusable_text_field.dart';
import '../../../../resources/widgets/profile_picker_field.dart';
import '../../../../utils/time_format.dart';
import '../../../controllers/my_details_controller.dart';
import '../../../controllers/userType_Controller.dart';

class ReligiousModalForm extends StatelessWidget {
  const ReligiousModalForm({Key? key}) : super(key: key);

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
                AppStrings.religiousBackground,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: editColor,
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
              AppStrings.religion,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.religionList,
                selectedValue: myDetailsController.selectedReligion,
                hintText: AppStrings.religion,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.community,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.communityList,
                selectedValue: myDetailsController.selectedCommunity,
                hintText: AppStrings.community,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.subCommunity,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.subCommunityList,
                selectedValue: myDetailsController.selectedSubCommunity,
                hintText: AppStrings.community,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.gothra,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.gothraList,
                selectedValue: myDetailsController.selectedGothra,
                hintText: AppStrings.gothra,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          _label(AppStrings.timeOfBirthLabel),
          Obx(() => ProfilePickerField(
                hintText: AppStrings.timeOfBirthLabel,
                value: myDetailsController.selectedBirthTime.value,
                icon: Icons.access_time,
                onTap: () => _pickTime(context, myDetailsController),
              )),
          _label(AppStrings.dateOfBirthLabel),
          Obx(() => ProfilePickerField(
                hintText: AppStrings.dateOfBirthLabel,
                value: _displayDate(myDetailsController.selectedBirthDate.value),
                icon: Icons.calendar_today_outlined,
                onTap: () => _pickDate(context, myDetailsController),
              )),
          _label(AppStrings.placeOfBirthLabel),
          ReusableTextFieldWidget(
            borderColor: Colors.grey,
            height: 40,
            hintText: AppStrings.placeOfBirthLabel,
            isMultiline: false,
            controller: myDetailsController.placeOfBirthController,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.motherTongue,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.motherTongueList,
                selectedValue: myDetailsController.selectedMothertongue,
                hintText: AppStrings.motherTongue,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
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
              const SizedBox(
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
                    myDetailsController.updatesReligiousBackground();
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

void showReligiousModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return const ReligiousModalForm();
    },
  );
}

Widget _label(String text) => Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8),
      child: Text(text, style: getMediumStyle(color: WedlockPalette.gray700)),
    );

/// Stored yyyy-MM-dd; shown dd/MM/yyyy like the sign-up form.
String _displayDate(String stored) {
  final DateTime? d = DateTime.tryParse(stored);
  return d == null ? stored : DateFormat('dd/MM/yyyy').format(d);
}

Future<void> _pickDate(BuildContext context, MyDetailsController c) async {
  final DateTime now = DateTime.now();
  final DateTime latest = DateTime(now.year - 18, now.month, now.day);
  final DateTime current =
      DateTime.tryParse(c.selectedBirthDate.value) ?? DateTime(latest.year - 7);
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: current.isAfter(latest) ? latest : current,
    firstDate: DateTime(1940),
    lastDate: latest,
  );
  if (picked != null) {
    c.selectedBirthDate.value = DateFormat('yyyy-MM-dd').format(picked);
  }
}

/// Shown and saved in 24-hour form ("16:54"); older "4:54 PM" values are read too.
Future<void> _pickTime(BuildContext context, MyDetailsController c) async {
  final List<String> hm = toTime24(c.selectedBirthTime.value).split(':');
  final int? h = hm.length == 2 ? int.tryParse(hm[0]) : null;
  final int? m = hm.length == 2 ? int.tryParse(hm[1]) : null;
  final TimeOfDay? picked = await showTimePicker(
    context: context,
    initialTime: (h != null && m != null)
        ? TimeOfDay(hour: h, minute: m)
        : const TimeOfDay(hour: 12, minute: 0),
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
      child: child!,
    ),
  );
  if (picked != null) {
    c.selectedBirthTime.value =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
  }
}
