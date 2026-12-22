import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../app/app_size_config.dart';
import '../../resources/assets/image_assets.dart';
import '../../resources/colors/wedlock_colours.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/intro_background.dart';
import '../../resources/strings/app_strings.dart';
import '../../resources/style/style.dart';
import '../../screens/onboarding/screen1.dart';
import '../../screens/onboarding/screen2.dart';
import '../../screens/onboarding/screen3.dart';
import '../controllers/userType_Controller.dart';
import '../../theme/wedlock_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    Screen1(),
    Screen3(),
    _IntroInfoPage(
      heading: AppStrings.splash3Heading,
      body: AppStrings.splash3SubHeading,
    ),
    _IntroInfoPage(
      heading: AppStrings.splash4Heading,
      body: AppStrings.splash4SubHeading,
    ),
    _PlansIntroCard(),
  ];

  bool get _isLastPage => _currentIndex == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _goToExploreFeatures(
      UserTypeController userTypeController) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userType', 'Standard');
    userTypeController.userType.value = 'Standard';
    Get.to(() => const Screen2());
  }

  @override
  Widget build(BuildContext context) {
    final UserTypeController userTypeController =
        Get.put(UserTypeController());
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: WedlockIntroDark.surface,
      statusBarIconBrightness: Brightness.light,
    ));
    AppSizes().init(context);

    return Scaffold(
      backgroundColor: WedlockIntroDark.surface,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Kit section 24, option B: navy, three cyan blooms, and the
          // Wedlock mark, which moves to a new position on each page.
          AnimatedSwitcher(
            duration: WedlockMotion.normal,
            child: IntroBackground(
              key: ValueKey<int>(_currentIndex),
              screen: _currentIndex + 1,
              child: const SizedBox.expand(),
            ),
          ),
          SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AnimatedOpacity(
                    opacity: _isLastPage ? 0 : 1,
                    duration: WedlockMotion.normal,
                    curve: WedlockMotion.curve,
                    child: IgnorePointer(
                      ignoring: _isLastPage,
                      child: ExcludeSemantics(
                        excluding: _isLastPage,
                        child: TextButton(
                          onPressed: () => Get.toNamed(RouteName.loginScreen),
                          child: const Text(
                            'Log in',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: WedlockIntroDark.link,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (!_isLastPage)
                    TextButton(
                      onPressed: () {
                        _controller.animateToPage(
                          _pages.length - 1,
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: const Text(
                        AppStrings.skip,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: WedlockIntroDark.muted,
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (value) {
                  setState(() => _currentIndex = value);
                },
                children: _pages,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 12),
              child: SmoothPageIndicator(
                controller: _controller,
                count: _pages.length,
                effect: const WormEffect(
                  dotWidth: 8,
                  dotHeight: 8,
                  activeDotColor: WedlockIntroDark.dotOn,
                  dotColor: WedlockIntroDark.dotOff,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: _isLastPage
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () =>
                                _goToExploreFeatures(userTypeController),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: WedlockIntroDark.button,
                              foregroundColor: WedlockIntroDark.onButton,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              AppStrings.continuee,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Already a member? ',
                              style: TextStyle(
                                fontSize: 14,
                                color: WedlockIntroDark.muted,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Get.toNamed(RouteName.loginScreen),
                              child: const Text(
                                'Log in',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: WedlockIntroDark.link,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  : SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: WedlockIntroDark.button,
                          foregroundColor: WedlockIntroDark.onButton,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          AppStrings.next,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
        ],
      ),
    );
  }
}

class _IntroInfoPage extends StatelessWidget {
  final String heading;
  final String body;

  const _IntroInfoPage({required this.heading, required this.body});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        children: [
          const SizedBox(height: 16),
          SizedBox(
            height: AppSizes.blockSizeVertical * 24,
            width: AppSizes.blockSizeVertical * 28,
            child: Image.asset(ImageAssets.splashLogo,
                fit: BoxFit.contain),
          ),
          const SizedBox(height: 36),
          Text(
            heading,
            textAlign: TextAlign.center,
            style: getBoldStyle(
              color: WedlockIntroDark.headline,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            body,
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
    );
  }
}

class _PlansIntroCard extends StatelessWidget {
  const _PlansIntroCard();

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        children: [
          const SizedBox(height: 16),
          SizedBox(
            height: AppSizes.blockSizeVertical * 20,
            width: AppSizes.blockSizeVertical * 24,
            child: Image.asset(ImageAssets.splashLogo,
                fit: BoxFit.contain),
          ),
          const SizedBox(height: 28),
          Text(
            AppStrings.splash5Heading,
            textAlign: TextAlign.center,
            style: getBoldStyle(
              color: WedlockIntroDark.headline,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Create a profile, browse and send interests without paying anything.',
            textAlign: TextAlign.center,
            style: getMediumStyleProxima16(
              color: WedlockIntroDark.body,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Premium and Exclusive are there when you want more.',
            textAlign: TextAlign.center,
            style: getMediumStyleProxima16(
              color: WedlockIntroDark.body,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
