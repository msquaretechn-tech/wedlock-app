import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_questions_widget.dart';
import '../../../resources/widgets/custom_text_widget.dart';
import '../../controllers/question_controller.dart';

class QuestionScreen1 extends StatelessWidget {
  const QuestionScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    final QuestionController questionController = Get.put(QuestionController());

    return SafeArea(
        child: Obx((){
          return Scaffold(
            backgroundColor:questionController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
            body: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: const [
                Padding(
                  padding: EdgeInsets.only(left: 10.0,right: 10,bottom: 10,top:0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(text: AppStrings.iAmA),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: CustomQuestionsWidget(
                    heading: AppStrings.woman,
                    section: 1,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: CustomQuestionsWidget(
                    heading: AppStrings.man,
                    section: 1,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: CustomQuestionsWidget(
                    heading: AppStrings.nonBinary,
                    section: 1,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: CustomQuestionsWidget(
                    heading: AppStrings.preferNotToSay,
                    section: 1,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(text: AppStrings.iAmLookingFor),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: CustomQuestionsWidget(
                    heading: "A woman",
                    section: 2,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: CustomQuestionsWidget(
                    heading: "A man",
                    section: 2,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: CustomQuestionsWidget(
                    heading: "A non-binary partner",
                    section: 2,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.0, left: 10, right: 10),
                  child: CustomQuestionsWidget(
                    heading: "I am open",
                    section: 2,
                  ),
                ),
              ],
            ),
          );
        })
    );
  }
}
