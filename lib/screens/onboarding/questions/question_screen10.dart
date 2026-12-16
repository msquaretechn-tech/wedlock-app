import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_heading_widget.dart';
import '../../../resources/widgets/custom_questions_widget.dart';
import '../../../resources/widgets/custom_text_widget.dart';
import '../../controllers/question_controller.dart';

class QuestionScreen10 extends StatelessWidget {
  const QuestionScreen10({super.key});

  @override
  Widget build(BuildContext context) {
    final QuestionController questionController = Get.put(QuestionController());

    return SafeArea(
        child: Obx((){
          return Scaffold(
            backgroundColor:questionController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
            body: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                const Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(
                          text:
                          AppStrings.question10Heading),
                    ],
                  ),
                ),
                const Padding(
                  padding:EdgeInsets.all(10.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomHeadingtWidget(
                          text: AppStrings.question10SubHeading
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 56),
                    child: const CustomQuestionsWidget(
                      heading: AppStrings.itsAmust,
                      section: 11,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 56),
                    child: const CustomQuestionsWidget(
                      heading: "Nice to have, not essential",
                      section: 11,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 56),
                    child: const CustomQuestionsWidget(
                      heading: AppStrings.doesNotMatter,
                      section: 11,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 56),
                    child: const CustomQuestionsWidget(
                      heading: AppStrings.preferNotToSay,
                      section: 11,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
        );
  }
}
