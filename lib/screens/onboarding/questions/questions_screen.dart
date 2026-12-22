import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wedlock_application/resources/strings/app_strings.dart';
import '../../../resources/widgets/custom_button.dart';
import '../../onboarding/questions/question_screen1.dart';
import '../../onboarding/questions/question_screen10.dart';
import '../../onboarding/questions/question_screen11.dart';
import '../../onboarding/questions/question_screen2.dart';
import '../../onboarding/questions/question_screen3.dart';
import '../../onboarding/questions/question_screen4.dart';
import '../../onboarding/questions/question_screen5.dart';
import '../../onboarding/questions/question_screen6.dart';
import '../../onboarding/questions/question_screen7.dart';
import '../../onboarding/questions/question_screen8.dart';
import '../../onboarding/questions/question_screen9.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/routes/routes_name.dart';
import '../../controllers/question_controller.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  final PageController _controller = PageController();
  final QuestionController questionController = Get.put(QuestionController());

  bool isLastPage = false;
  bool isBack = false;
  final int _totalPages = 11;

  double _progress = 0;
  int _clicks = 0;

  List<Widget> pages = [
    const QuestionScreen1(),
    const QuestionScreen2(),
    const QuestionScreen3(),
    const QuestionScreen4(),
    const QuestionScreen5(),
    const QuestionScreen6(),
    const QuestionScreen7(),
    const QuestionScreen8(),
    const QuestionScreen9(),
    const QuestionScreen10(),
    const QuestionScreen11(),
  ];

  final Map<int, List<int>> requiredQuestionsMap = {
    0: [1, 2],
    1: [3],
    2: [4],
    3: [5],
    4: [6],
    5: [7],
    6: [8],
    7: [9],
    8: [10],
    9: [11],
    10: [12],
  };

  @override
  void initState() {
    super.initState();
    questionController.loadPageIndex().then((_) {
      _controller.jumpToPage(questionController.currentPageIndex.value);
      _progress = (questionController.currentPageIndex.value + 1) / _totalPages;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _incrementProgress() {
    setState(() {
      _clicks++;
      _progress = (questionController.currentPageIndex.value + 1) / _totalPages;
      if (_progress > 1.0) {
        _progress = 1.0;
      }
      _controller.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    });
  }

  void _decrementProgress() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_clicks > 0) {
        _clicks--;
        _progress = questionController.currentPageIndex.value / _totalPages;
        handleBack();

      } else {

        if(_clicks < 0){
          _clicks--;
          _progress = questionController.currentPageIndex.value / _totalPages;
          handleBack();
        }else{
          prefs.setInt(PreferencesString.currentPageIndex,0);
          prefs.remove(PreferencesString.selectedAnswers);
          if (Get.previousRoute == RouteName.welcomeScreen) {
            Get.back();
          } else {
            Get.offNamed(RouteName.welcomeScreen);
          }
        }

      }
    });
  }

  Future<void> handleContinue() async {
    if (await _canMoveToNextPage()) {
      questionController.currentPageIndex.value++;
      await questionController.savePageIndex();
      if (questionController.currentPageIndex.value == _totalPages) {
        Get.toNamed(RouteName.registerScreen);
      } else {
        _incrementProgress();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
         const SnackBar(
            content: Text(AppStrings.answerMessage)),
      );
    }
  }

  Future<bool> _canMoveToNextPage() async {
    int currentPageIndex = questionController.currentPageIndex.value;
    List<int> requiredQuestionsOnCurrentPage =
        requiredQuestionsMap[currentPageIndex] ?? [];

    return requiredQuestionsOnCurrentPage.every((questionId) =>
        questionController.selectedAnswers
            .any((answer) => answer['questionId'] == questionId));
  }

  void handleBack() {
    if (questionController.currentPageIndex.value > 0) {
      setState(() {
        questionController.currentPageIndex.value -= 1;
      });
      _controller.previousPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void handlePageChanged(int index) {
    setState(() {
      questionController.currentPageIndex.value = index;
      _progress = (index + 1) / _totalPages;
      isLastPage = (index == _totalPages - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
   /* SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColor.secondaryColor,
      statusBarIconBrightness: Brightness.light,
    ));*/

    questionController.loadUserType();

    AppSizes().init(context);
    return Obx((){
      return Scaffold(
        backgroundColor:questionController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
        body: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Column(
                    children: [
                      SizedBox(
                        height: AppSizes.blockSizeVertical * 4,
                      ),
                      Row(
                        children: [
                          const SizedBox(width: 18),
                          Expanded(
                            child: Container(
                              height: 10,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(10)),
                              ),
                              child: ClipRRect(
                                borderRadius:
                                const BorderRadius.all(Radius.circular(10)),
                                child: LinearProgressIndicator(
                                  value: _progress,
                                  backgroundColor: Colors.white,
                                  valueColor: const AlwaysStoppedAnimation<Color>(
                                      Colors.green),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          Padding(
                            padding: const EdgeInsets.only(right: 18),
                            child: Text(
                              '${questionController.currentPageIndex.value + 1}/$_totalPages',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: MediaQuery.sizeOf(context).height * 0.7,
                        child: PageView(
                          physics: const NeverScrollableScrollPhysics(),
                          controller: _controller,
                          onPageChanged: handlePageChanged,
                          children: pages,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 30, left: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomButton(
                    textColor: Colors.white,
                    backgroundColor: Colors.transparent,
                    borderColor: Colors.white.withValues(alpha: 0.7),
                    width: AppSizes.blockSizeHorizontal * 42,
                    label: "Back",
                    onPressed: _decrementProgress,
                  ),
                  CustomButton(
                    textColor: questionController.userType == "Exclusive"
                        ? AppColor.primaryColor
                        : AppColor.secondaryColor,
                    width: AppSizes.blockSizeHorizontal * 42,
                    label: AppStrings.next,
                    onPressed: isLastPage
                        ? () async {
                            SharedPreferences prefs =
                                await SharedPreferences.getInstance();
                            await _canMoveToNextPage();
                            await prefs.setInt(
                                PreferencesString.currentPageIndex, 10);
                            Get.toNamed(RouteName.registerScreen);
                          }
                        : handleContinue,
                    backgroundColor: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      );

    });
  }
}
