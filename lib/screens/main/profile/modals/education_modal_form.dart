import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_size_config.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_button.dart';
import '../../../../resources/widgets/reusable_dropdown_list_widget.dart';
import '../../../controllers/my_details_controller.dart';
import '../../../controllers/userType_Controller.dart';

class EducationModalForm extends StatelessWidget {
  const EducationModalForm({Key? key}) : super(key: key);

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
                AppStrings.educationAndFinancial,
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
          for (final (label, items, selected) in [
            (AppStrings.qualification, myDetailsController.educationList, myDetailsController.selectedEducation),
            (AppStrings.occupations, myDetailsController.occupationList, myDetailsController.selectedOccupation),
            (AppStrings.workingStatus, myDetailsController.workingStatusList, myDetailsController.selectedWorkingStatus),
            (AppStrings.incomes, myDetailsController.incomeList, myDetailsController.selectedIncome),
          ]) ...[
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8),
              child: Text(
                label,
                style: getMediumStyle(color: WedlockPalette.gray700),
              ),
            ),
            SizedBox(
                height: 40,
                width: double.infinity,
                child: ReusableDropdownListWidget(
                  items: items,
                  selectedValue: selected,
                  hintText: label,
                  onChanged: (value) {},
                  hintColor: Colors.black38,
                  dropDownColor: Colors.black,
                  borderColor: Colors.grey,
                  iconColor: Colors.grey,
                )),
          ],
          SizedBox(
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
                  Navigator.of(context).pop();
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
                    myDetailsController.updatesEducationalBackground();
                    Navigator.pop(context);
                  },
                  backgroundColor: editColor,
                  textColor: AppColor.whiteColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

void educationalBackgroundModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return EducationModalForm();
    },
  );
}
