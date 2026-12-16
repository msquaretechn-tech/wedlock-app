import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_dropdown_list_widget.dart';
import '../../../resources/widgets/custom_heading_widget.dart';
import '../../../resources/widgets/custom_text_widget.dart';
import '../../controllers/my_age_controller.dart';
import '../../controllers/question_controller.dart';

class QuestionScreen7 extends StatelessWidget {
  const QuestionScreen7({super.key});

  @override
  Widget build(BuildContext context) {
    final QuestionController questionController = Get.put(QuestionController());
    final AgeRangeController ageRangeController = Get.put(AgeRangeController());
    final FromAgeController fromAgeController = Get.put(FromAgeController());
    final ToAgeController toAgeController = Get.put(ToAgeController());

    AppSizes().init(context);
    return SafeArea(
        child: Obx((){
          return Scaffold(
            backgroundColor:questionController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
            body: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                Column(
                  children: [
                    const Padding(
                      padding:  EdgeInsets.all(10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomTextWidget(
                              text: AppStrings.question7Heading),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomHeadingtWidget(
                            text:AppStrings.question7SubHeading,
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: AppSizes.blockSizeHorizontal * 98,
                        child: FromAgeDropdownListWidget(
                          defaultValue: "Select age",
                          fromAgeController: fromAgeController,
                          borderColor: AppColor
                              .secondaryColor, // Customize border color if needed
                          iconColor:
                          AppColor.whiteColor, // Customize icon color if needed
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    const Text(
                      "To",
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: AppSizes.blockSizeHorizontal * 98,
                        child: ToAgeDropdownListWidget(
                          defaultValue: "Select age",
                          toAgeController: toAgeController,
                          borderColor: AppColor
                              .secondaryColor, // Customize border color if needed
                          iconColor:
                          AppColor.whiteColor, // Customize icon color if needed
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        })
        );
  }
}
