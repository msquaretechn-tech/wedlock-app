import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../resources/widgets/reusable_dropdown_list_widget.dart';
import '../../../../resources/widgets/reusable_text_field.dart';
import '../../../../app/app_size_config.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/routes/routes_name.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_button.dart';
import '../controllers/my_details_controller.dart';

class ReAuthenticationDialog extends StatelessWidget {
  const ReAuthenticationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final MyDetailsController myDetailsController =
    Get.put(MyDetailsController());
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
              const Text(
                AppStrings.basicAndLifestyle,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColor.secondaryColor,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: const Icon(Icons.clear),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.displayName,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),

          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                fontSize: 12,
                width: AppSizes.blockSizeHorizontal * 40,
                height: 40,
                borderColor: Colors.grey,
                label: AppStrings.cancel,
                onPressed: () {
                  // Get.toNamed(RouteName.subscriptionPlanScreen);
                },
                backgroundColor: AppColor.activeColor,
                textColor: AppColor.blackColor,
              ),
              const SizedBox(width: 5),
              CustomButton(
                width: AppSizes.blockSizeHorizontal * 40,
                fontSize: 12,
                height: 40,
                borderColor: AppColor.secondaryColor,
                isLoading: myDetailsController.isLoading.value,
                label: AppStrings.save,
                onPressed: () {
                  myDetailsController.updatesMyLifeStyle();
                  Navigator.pop(context);

                },
                backgroundColor: AppColor.secondaryColor,
                textColor: AppColor.whiteColor,
              )

            ],
          ),
        ],
      ),
    );
  }
}

void showReAuthenticationDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return const ReAuthenticationDialog();
    },
  );
}
