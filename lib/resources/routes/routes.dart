import 'package:get/get.dart';
import 'package:wedlock_application/screens/plan/exclusive_payment_screen.dart';
import '../../resources/routes/routes_name.dart';
import '../../screens/auth/change_password_screen.dart';
import '../../screens/auth/login_otp_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/otp_fillup_screen.dart';
import '../../screens/auth/otp_screen.dart';
import '../../screens/auth/otp_verification_success_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/auth/reset_password_screen.dart';
import '../../screens/auth/set_password_screen.dart';
import '../../screens/main/chat/chat_screen.dart';
import '../../screens/main/chat/message_screen.dart';
import '../../screens/main/discover/discover_screen.dart';
import '../../screens/main/main_screen.dart';
import '../../screens/main/notification/notification_screen.dart';
import '../../screens/main/profile/my_profile_screen.dart';
import '../../screens/main/profile/profile_screen.dart';
import '../../screens/onboarding/check_exclusive_screen.dart';
import '../../screens/onboarding/explore_feature_screen.dart';
import '../../screens/onboarding/form/final_upload_form.dart';
import '../../screens/onboarding/form/location_fdetails_form.dart';
import '../../screens/onboarding/form/personal_details_form.dart';
import '../../screens/onboarding/form/qualification_form.dart';
import '../../screens/onboarding/form/upload_photo_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/onboarding/questions/questions_screen.dart';
import '../../screens/onboarding/welcome_screen.dart';
import '../../screens/onboarding/before_we_start_screen.dart';
import '../../screens/plan/billing/congratulation_screen.dart';
import '../../screens/plan/billing/review_summary_screen.dart';
import '../../screens/plan/billing/select_payment_method_screen.dart';
import '../../screens/plan/plan_and_billing_screen.dart';
import '../../screens/plan/subscription_plane_screen.dart';
import '../../screens/auth/reset_otp_verification_screen.dart';
import '../../screens/splash/splash_screen.dart';

class AppRoutes {
  static appRoutes() => [
        GetPage(
          name: RouteName.splashScreen,
          page: () => const SplashScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.onboardingScreen,
          page: () => const OnboardingScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.checkExclusiveScreen,
          page: () => const CheckExclusiveScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.questionsScreen,
          page: () => const QuestionScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.registerScreen,
          page: () => const RegisterScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.OtpScreen,
          page: () => const OtpScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.OtpFillupScreen,
          page: () => const OtpFillupScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.OtpverificationSuccessScreen,
          page: () => const OtpVerificationSuccessScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.loginScreen,
          page: () => const LoginScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.loginOtpScreen,
          page: () => const LoginOtpScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.rightToLeftWithFade,
        ),
        GetPage(
          name: RouteName.resetPasswordScreen,
          page: () => const ResetPasswordScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.resetOtpVerificationScreen,
          page: () => const ResetOtpVerificationScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.changePasswordScreen,
          page: () => const ChangePasswordScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.personalDetailsFormScreen,
          page: () => const PersonalDetailsFormScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.qualificationDetailsFormScreen,
          page: () => const QualificationDetailsFormScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.locationDetailsFormScreen,
          page: () => const LocationDetailsFormScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.uploadPhotoScreen,
          page: () => const UploadPhotoScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.finalUploadFormScreen,
          page: () => FinalUploadForm(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.subscriptionPlanScreen,
          page: () => SubscriptionPlaneScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
    GetPage(
      name: RouteName.exclusivePaymentScreen,
      page: () => ExclusivePaymentScreen(),
      transitionDuration: const Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade,
    ),
        GetPage(
          name: RouteName.mainScreen,
          page: () => const MainScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.profileScreen,
          page: () => const ProfileScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.myProfileScreen,
          page: () => const MyProfileScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.notificationScreen,
          page: () => const NotificationScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.chatScreen,
          page: () => ChatScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.messageScreen,
          page: () => MessageScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.leftToRightWithFade,
        ),
        GetPage(
          name: RouteName.discoverFilterScreen,
          page: () => const DiscoverScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.cupertinoDialog,
        ),
        GetPage(
          name: RouteName.selectPaymentMethodScreen,
          page: () => const SelectPaymentMethodScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.cupertinoDialog,
        ),
        GetPage(
          name: RouteName.reviewSummaryScreen,
          page: () => const ReviewSummaryScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.cupertinoDialog,
        ),
        GetPage(
          name: RouteName.congratulationScreen,
          page: () => const CongratulationScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.cupertinoDialog,
        ),
        GetPage(
          name: RouteName.planAndBillingScreen,
          page: () => const PlanAndBillingScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.cupertinoDialog,
        ),
        GetPage(
          name: RouteName.welcomeScreen,
          page: () => const WelcomeScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.cupertinoDialog,
        ),
        GetPage(
          name: RouteName.exploreFeatureScreen,
          page: () => const ExploreFeatureScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.cupertinoDialog,
        ),
        GetPage(
          name: RouteName.setPasswordScreen,
          page: () => const SetPasswordScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.cupertinoDialog,
        ),
        GetPage(
          name: RouteName.beforeWeStartScreen,
          page: () => const BeforeWeStartScreen(),
          transitionDuration: const Duration(milliseconds: 250),
          transition: Transition.cupertinoDialog,
        ),
      ];
}
