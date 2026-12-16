import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_heading_widget.dart';
import '../../../resources/widgets/custom_questions_widget.dart';
import '../../../resources/widgets/custom_text_widget.dart';
import '../../controllers/question_controller.dart';

class QuestionScreen3 extends StatelessWidget {
  const QuestionScreen3({super.key});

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
                    padding:  EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextWidget(text: AppStrings.question3Heading),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomHeadingtWidget(
                            text:AppStrings.question3SubHeading
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                    child: SizedBox(
                        height: 50,
                        child: CustomQuestionsWidget(
                          heading: AppStrings.seriousToMarried,
                          section: 4,
                        )),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                    child: SizedBox(
                        height: 50,
                        child: CustomQuestionsWidget(
                          heading: AppStrings.shouldUnderstand,
                          section: 4,
                        )),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                    child: SizedBox(
                        height: 50,
                        child: CustomQuestionsWidget(
                          heading: AppStrings.notSure,
                          section: 4,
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
