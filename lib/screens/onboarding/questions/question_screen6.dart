import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/widgets/custom_dropdown_list_widget.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_heading_widget.dart';
import '../../../resources/widgets/custom_text_widget.dart';
import '../../controllers/my_age_controller.dart';
import '../../controllers/question_controller.dart';

class QuestionScreen6 extends StatelessWidget {
  const QuestionScreen6({super.key});

  @override
  Widget build(BuildContext context) {
    final QuestionController questionController = Get.put(QuestionController());
    final MyAgeController ageController = Get.put(MyAgeController());
    AppSizes().init(context);
    return SafeArea(
        child: Obx((){
          return Scaffold(
            backgroundColor:questionController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextWidget(text: AppStrings.question6Heading),
                      ],
                    ),
                  ),
                  const Padding(
                    padding:  EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomHeadingtWidget(text: AppStrings.question6SubHeading)
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: AppSizes.blockSizeHorizontal*98,
                      child: ageController.isFromDob.value &&
                              ageController.selectedValue.value.isNotEmpty
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.6),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${ageController.selectedValue.value} years',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const Text(
                                    'From date of birth',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : MyAgeDropdownListWidget(
                              defaultValue: "Select age",
                              myAgeController: ageController,
                              borderColor: AppColor.secondaryColor,
                              iconColor: AppColor.whiteColor,
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }));
  }
}
