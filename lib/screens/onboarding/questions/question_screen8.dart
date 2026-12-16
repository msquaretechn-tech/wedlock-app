import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_heading_widget.dart';
import '../../../resources/widgets/custom_questions_widget.dart';
import '../../../resources/widgets/custom_text_widget.dart';
import '../../controllers/question_controller.dart';

class QuestionScreen8 extends StatelessWidget {
  const QuestionScreen8({super.key});

  @override
  Widget build(BuildContext context) {
    final QuestionController questionController = Get.put(QuestionController());

    return  SafeArea(
        child: Obx((){
          return Scaffold(
            backgroundColor:questionController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextWidget(
                            text:
                            AppStrings.question8Heading),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomHeadingtWidget(
                            text:
                            AppStrings.question8SubHeading)
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                    child: SizedBox(
                        height: 50,
                        child: CustomQuestionsWidget(
                          heading: AppStrings.yes,
                          section: 9,
                        )),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                    child: SizedBox(
                        height: 50,
                        child: CustomQuestionsWidget(
                          heading: AppStrings.no,
                          section: 9,
                        )),
                  ),
                  Padding(
                    padding:  EdgeInsets.only(top: 5.0, left: 10, right: 10),
                    child: SizedBox(
                        height: 50,
                        child: CustomQuestionsWidget(
                          heading: AppStrings.doesNotMatter,
                          section: 9,
                        )),
                  ),
                ],
              ),
            ),
          );
        })
        );
  }
}
