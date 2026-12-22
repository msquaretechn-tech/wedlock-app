import 'package:wedlock_application/resources/widgets/wedlock_app_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../resources/strings/app_strings.dart';
import '../../resources/getx_loclization/languages.dart';
import '../../resources/routes/routes.dart';
import '../../screens/controllers/fcm_services.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import 'screens/plan/payment/iap_service.dart';
import 'theme/app_text_theme.dart';
import 'theme/wedlock_theme.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(<String>['poppins_font'], license);
  });

  await Firebase.initializeApp();
  await IapService.instance.init();
  final fcmService = FCMService();
  final fcmToken = await fcmService.getDeviceToken();

  SharedPreferences pref = await SharedPreferences.getInstance();
  if (fcmToken != null && fcmToken.isNotEmpty) {
    await pref.setString(PreferencesString.fcmToken, fcmToken);
  }

  ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(navigatorKey);
  ZegoUIKitPrebuiltCallInvitationService().useSystemCallingUI([ZegoUIKitSignalingPlugin()],);

  runApp(MyApp(navigatorKey: navigatorKey));
}

class MyApp extends StatefulWidget {
  final GlobalKey<NavigatorState> navigatorKey;

  const MyApp({super.key, required this.navigatorKey});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      translations: Languages(),
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      theme: wedlockTheme().copyWith(
        elevatedButtonTheme: WedlockType.filledButtonTheme,
        // Inner (pushed) pages: one title style, centred, white, no tint.
        // Tab screens use WedlockAppBar instead.
        appBarTheme: const AppBarTheme(
          titleTextStyle: WedlockAppBar.pageTitle,
          centerTitle: true,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          foregroundColor: WedlockLight.text,
          elevation: 0,
          scrolledUnderElevation: 0.5,
        ),
      ),
      navigatorKey: widget.navigatorKey,
      getPages: AppRoutes.appRoutes(),
      builder: (context, child) {
        // The layouts use fixed pixel sizes, so an unlimited system font
        // size (Android "Font size: Largest" = 1.3x+) truncates titles,
        // chips, tab labels and profile cards. Allow some growth for
        // readability, but cap it so nothing gets cut off.
        return MediaQuery.withClampedTextScaling(
          minScaleFactor: 1.0,
          maxScaleFactor: 1.1,
          child: Container(
            color: Colors.white,
            child: SafeArea(
              top: false,
              bottom: true,
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        );
      },
    );
  }
}
