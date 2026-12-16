import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_heading_widget.dart';
import '../../../resources/widgets/custom_questions_widget.dart';
import '../../../resources/widgets/custom_text_widget.dart';
import '../../controllers/question_controller.dart';

class QuestionScreen5 extends StatelessWidget {
  const QuestionScreen5({super.key});

  @override
  Widget build(BuildContext context) {
    final QuestionController questionController = Get.put(QuestionController());

    return Obx((){
      return SafeArea(
          child: Scaffold(
            backgroundColor:questionController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,

            body: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: const [
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomTextWidget(text: AppStrings.question5Heading),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomHeadingtWidget(
                              text: AppStrings.question5SubHeading),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                      child: CustomQuestionsWidget(
                        heading: AppStrings.mySelf,
                        section: 6,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                      child: CustomQuestionsWidget(
                        heading: AppStrings.child,
                        section: 6,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                      child: CustomQuestionsWidget(
                        heading: AppStrings.siblings,
                        section: 6,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                      child: CustomQuestionsWidget(
                        heading: AppStrings.relative,
                        section: 6,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                      child: CustomQuestionsWidget(
                        heading: AppStrings.friend,
                        section: 6,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(12, 16, 12, 4),
                      child: Text(
                        "The person the profile is for has to agree to it, and will confirm their own email and mobile.",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ));
    });
  }
}
