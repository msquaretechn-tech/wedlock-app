import 'package:wedlock_application/resources/colors/wedlock_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../resources/colors/app_color.dart';
import '../../screens/controllers/question_controller.dart';
import '../../screens/controllers/interest_controller.dart';

class InterestWidget extends StatelessWidget {
  final String heading;
  final double fontSize;
  final int maxLine;

  const InterestWidget({
    super.key,
    required this.heading,
    this.fontSize = 14,
    this.maxLine = 2,
  });

  @override
  Widget build(BuildContext context) {
    final InterestController interestController =
        Get.find<InterestController>();
    final QuestionController questionController = Get.put(QuestionController());

    return Obx(() {
      bool isSelected = interestController.selectedInterests.contains(heading);

      return GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          if (heading == "None") {
            interestController.selectNone();
          } else {
            interestController.toggleInterest(heading);
          }
        },
        child: Container(
                constraints: const BoxConstraints(minHeight: 60),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColor.activeColor
                      : AppColor.inactiveColor,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          heading,
                          style: TextStyle(
                            fontSize: fontSize,
                            height: 1.25,
                            leadingDistribution: TextLeadingDistribution.even,
                            fontWeight: FontWeight.w600,
                            color: WedlockIntroDark.surface,
                          ),
                          strutStyle: StrutStyle(
                            fontSize: fontSize,
                            height: 1.25,
                            leadingDistribution: TextLeadingDistribution.even,
                            forceStrutHeight: true,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: maxLine,
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () {
                          if (heading == "None") {
                            interestController.selectNone();
                          } else {
                            interestController.toggleInterest(heading);
                          }
                        },
                        child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              border: Border.all(
                                color:isSelected
                                    ? (questionController.userType == "Exclusive"
                                    ? AppColor.primaryColor
                                    : AppColor.secondaryColor)
                                    : Colors.white,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(4.0),
                              color:
                              isSelected
                                  ? (questionController.userType == "Exclusive"
                                  ? AppColor.primaryColor
                                  : AppColor.secondaryColor)
                                  : Colors.white,
                            ),
                            child: isSelected
                                ? const Icon(
                                    Icons.check,
                                    size: 16.0,
                                    color: AppColor.whiteColor,
                                  )
                                : const SizedBox(
                                    width: 16.0,
                                    height: 16.0,
                                  ),
                          ),
                      ),
                    ],
                  ),
                ),
              ),
      );
    });
  }
}

class CustomQuestionsWidget extends StatelessWidget {
  final String heading;
  final int section;

  const CustomQuestionsWidget({
    super.key,
    required this.heading,
    required this.section,
  });

  @override
  Widget build(BuildContext context) {
    final QuestionController questionController =
        Get.find<QuestionController>();

    return Obx(() {
      bool isSelected = false;
      switch (section) {
        case 1:
          isSelected = questionController.selectedOption1.value == heading;
          break;
        case 2:
          isSelected = questionController.selectedOption2.value == heading;
          break;
        case 3:
          isSelected = questionController.selectedOption3.value == heading;
          break;
        case 4:
          isSelected = questionController.selectedOption4.value == heading;
          break;
        case 5:
          isSelected = questionController.selectedOption5.value == heading;
          break;
        case 6:
          isSelected = questionController.selectedOption6.value == heading;
          break;
        case 9:
          isSelected = questionController.selectedOption9.value == heading;
          break;
        case 10:
          isSelected = questionController.selectedOption10.value == heading;
          break;
        case 11:
          isSelected = questionController.selectedOption11.value == heading;
          break;
        // Add more cases as needed for additional sections
      }

      return GestureDetector(
        onTap: () {
          questionController.updateSelection(section, heading);
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected
                ? AppColor.activeColor
                : AppColor.inactiveColor,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    heading,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: WedlockIntroDark.surface,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Center(
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: WedlockIntroDark.surface,
                        width: 2.0,
                      ),
                      color: Colors.white,
                    ),
                    child: isSelected
                        ? Center(
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: WedlockIntroDark.surface,
                              ),
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
