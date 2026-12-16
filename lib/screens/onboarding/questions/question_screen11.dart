import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_questions_widget.dart';
import '../../../resources/widgets/custom_text_widget.dart';
import '../../controllers/interest_controller.dart';
import '../../controllers/question_controller.dart';

class QuestionScreen11 extends StatelessWidget {
  const QuestionScreen11({super.key});

  @override
  Widget build(BuildContext context) {
    final QuestionController questionController = Get.put(QuestionController());

    final InterestController interestController = Get.put(InterestController());

    ever(interestController.selectedInterests, (List<String> selectedInterests) {
      questionController.updateSelectedInterests(selectedInterests);
    });

    return SafeArea(
      child: Obx((){
        return Scaffold(
          backgroundColor:questionController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Padding(
                    padding:  EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextWidget(
                            text: AppStrings.question11Heading),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            AppStrings.question11SubHeading,
                            style: TextStyle(
                              fontSize: 15,
                              color: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ...[
                    'Sport',
                    'Photography',
                    'Dancing',
                    'Reading',
                    'Art',
                    'Music',
                    'Cooking',
                    'Cinema',
                    'History',
                    'Craft',
                    'Pottery',
                    'Carpentry',
                    'Collecting',
                    'Travel',
                    'Volunteering',
                  ].map(
                    (interest) => Padding(
                      padding: const EdgeInsets.only(
                          top: 5.0, left: 10, right: 10),
                      child: InterestWidget(
                        heading: interest,
                        fontSize: 14,
                        maxLine: 1,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    child: Divider(height: 1, color: Colors.white24),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 10, right: 10),
                    child: InterestWidget(
                      heading: 'None',
                      fontSize: 14,
                      maxLine: 1,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ],
          ),
        );
      })
    );
  }
}
