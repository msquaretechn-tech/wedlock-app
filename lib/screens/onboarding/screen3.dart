import 'package:flutter/material.dart';
import '../../app/app_size_config.dart';
import '../../resources/style/style.dart';
import '../../resources/colors/wedlock_colours.dart';
import '../../resources/assets/image_assets.dart';
import '../../resources/strings/app_strings.dart';


class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    return Scaffold(
      // Transparent: OnboardingScreen paints IntroBackground behind every page.
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 16),
              SizedBox(
                height: AppSizes.blockSizeVertical * 24,
                width: AppSizes.blockSizeVertical * 28,
                child: Image.asset(ImageAssets.splashLogo,
                fit: BoxFit.contain),
              ),
              const SizedBox(height: 36),
              Text(
                AppStrings.splash2Heading,
                textAlign: TextAlign.center,
                style: getBoldStyle(
                  color: WedlockIntroDark.headline,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppStrings.splash2SubHeading,
                textAlign: TextAlign.center,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: getMediumStyleProxima16(
                  color: WedlockIntroDark.body,
                  fontSize: 15,
                ).copyWith(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
