import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../app/app_size_config.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/intro_background.dart';
import '../../theme/wedlock_theme.dart';
import '../controllers/userType_Controller.dart';
import 'exclusive_intro_screen.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  final PageController _controller = PageController(viewportFraction: 0.82);

  late Timer _autoSlideTimer;
  int _currentPage = 0;

  static const List<Map<String, String>> _cards = [
    {
      'image': 'assets/images/01-exclusive-matchmaking.jpg',
      'title': 'Exclusive matchmaking',
      'subtitle': 'Introductions made by a person, and priority placement in searches. Entry is by criteria.',
    },
    {
      'image': 'assets/images/02-search-what-matters.jpg',
      'title': 'Search on what matters to you',
      'subtitle': 'Nationality, mother tongue, religion and community.',
    },
    {
      'image': 'assets/images/03-profiles-real-depth.jpg',
      'title': 'Profiles with real depth',
      'subtitle': 'Education, family, faith and values.',
    },
    {
      'image': 'assets/images/04-message-voice-video.jpg',
      'title': 'Message, voice or video',
      'subtitle': 'When you are both ready. Never before.',
    },
    {
      'image': 'assets/images/05-email-mobile-confirmed.jpg',
      'title': 'Email and mobile confirmed',
      'subtitle': 'Before any profile goes live.',
    },
    {
      'image': 'assets/images/06-report-anyone.jpg',
      'title': 'Report anyone, in one tap',
      'subtitle': 'A person reviews every report.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted || !_controller.hasClients) return;
      final nextPage = (_currentPage + 1) % _cards.length;
      _controller.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentPage = nextPage);
    });
  }

  @override
  void dispose() {
    _autoSlideTimer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    return Scaffold(
      // Transparent so IntroBackground's blooms show (kit sections 02 and 24).
      backgroundColor: Colors.transparent,
      body: IntroBackground.howWedlockWorks(
        child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: WedlockSpace.gutter, bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: WedlockSpace.gutter),
                child: Text(
                  'How Wedlock works',
                  textAlign: TextAlign.center,
                  style: WedlockText.display.copyWith(
                    color: WedlockDark.text,
                  ),
                ),
              ),
              const SizedBox(height: WedlockSpace.sm),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: WedlockSpace.lg),
                child: Text(
                  'Six things worth knowing before you join.',
                  textAlign: TextAlign.center,
                  style: WedlockText.body.copyWith(
                    color: WedlockDark.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 225,
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (index) => setState(() => _currentPage = index),
                  itemCount: _cards.length,
                  itemBuilder: (context, index) {
                    final card = _cards[index];
                    return GestureDetector(
                      onTap: index == 0
                          ? () => Get.to(() => const ExclusiveIntroScreen())
                          : null,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: Center(
                          child: AspectRatio(
                            aspectRatio: 4 / 3,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.asset(
                                    card['image']!,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    bottom: 14,
                                    left: 14,
                                    right: 14,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          card['title']!,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          card['subtitle']!,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: WedlockPalette.teal50,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              SmoothPageIndicator(
                controller: _controller,
                count: _cards.length,
                effect: const WormEffect(
                  dotWidth: 8,
                  dotHeight: 8,
                  activeDotColor: WedlockDark.dotActive,
                  dotColor: WedlockDark.dotInactive,
                ),
              ),
              const SizedBox(height: 18),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: WedlockSpace.gutter),
                padding: const EdgeInsets.symmetric(
                    horizontal: WedlockSpace.md, vertical: 14),
                decoration: BoxDecoration(
                  color: WedlockDark.surface,
                  borderRadius: BorderRadius.circular(WedlockShape.card),
                  border: Border.all(color: WedlockDark.cardBorder, width: 1),
                ),
                child: const Column(
                  children: [
                    _PlanStripRow(
                      tier: 'Standard',
                      benefit: 'Browse, save, interests',
                    ),
                    SizedBox(height: 8),
                    _PlanStripRow(
                      tier: 'Premium',
                      benefit: 'Full profiles, unlimited messages, video calls',
                    ),
                    SizedBox(height: 8),
                    _PlanStripRow(
                      tier: 'Exclusive',
                      benefit:
                          'Introductions by a person, priority in searches',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: WedlockSpace.sm),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: WedlockSpace.lg),
                child: Text(
                  'You can change plan at any time.',
                  textAlign: TextAlign.center,
                  style: WedlockText.caption.copyWith(
                    color: WedlockDark.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: WedlockSpace.md),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: WedlockSpace.gutter),
                // Kit section 02: Exclusive purple, one-line body, and a real
                // button instead of a chevron.
                child: Container(
                  decoration: BoxDecoration(
                    color: WedlockDark.surfaceExclusive,
                    borderRadius: BorderRadius.circular(WedlockShape.card),
                    border: Border.all(color: WedlockDark.cardBorder, width: 1),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Exclusive matchmaking',
                        style: WedlockText.title.copyWith(
                          fontSize: 19,
                          color: WedlockExclusive.text,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'A selective plan for accomplished members.',
                        softWrap: true,
                        style: WedlockText.body.copyWith(
                          fontSize: 14,
                          color: WedlockExclusive.textMuted,
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: FilledButton(
                          onPressed: () =>
                              Get.to(() => const ExclusiveIntroScreen()),
                          style: FilledButton.styleFrom(
                            backgroundColor: WedlockExclusive.buttonFill,
                            foregroundColor: WedlockExclusive.buttonLabel,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(WedlockShape.button),
                            ),
                            textStyle: WedlockText.body.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: const Text('Check if you qualify'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: WedlockSpace.md),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: WedlockSpace.gutter),
                child: SizedBox(
                  width: double.infinity,
                  height: WedlockShape.buttonHeight,
                  child: ElevatedButton(
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setString('userType', 'Standard');
                      Get.put(UserTypeController()).userType.value = 'Standard';
                      Get.toNamed(RouteName.beforeWeStartScreen);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: WedlockDark.buttonFill,
                      foregroundColor: WedlockDark.buttonLabel,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(WedlockShape.button),
                      ),
                    ),
                    child: Text(
                      'Get Started Free',
                      style: WedlockText.label.copyWith(
                        color: WedlockDark.buttonLabel,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'Already a member? ',
                    style: WedlockText.body.copyWith(
                      fontSize: 14,
                      color: WedlockDark.textMuted,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.toNamed(RouteName.loginScreen),
                    child: Text(
                      'Log in',
                      style: WedlockText.label.copyWith(
                        fontSize: 14,
                        color: WedlockDark.accent,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

class _PlanStripRow extends StatelessWidget {
  final String tier;
  final String benefit;

  const _PlanStripRow({required this.tier, required this.benefit});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 88,
          child: Text(
            tier,
            // Kit review §5: the plan names are what is being sold — 15, not caption size.
            style: WedlockText.label.copyWith(
              fontWeight: FontWeight.w600,
              color: WedlockDark.text,
            ),
          ),
        ),
        Expanded(
          child: Text(
            benefit,
            style: WedlockText.label.copyWith(
              fontWeight: FontWeight.w400,
              color: WedlockDark.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}
