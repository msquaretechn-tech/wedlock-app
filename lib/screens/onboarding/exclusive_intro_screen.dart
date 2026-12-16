import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/wedlock_footer.dart';
import '../../resources/widgets/wedlock_footer_buttons.dart';
import '../../theme/wedlock_theme.dart';

class ExclusiveIntroScreen extends StatelessWidget {
  const ExclusiveIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WedlockExclusive.page,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: kWedlockGutter,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 12),
                    SizedBox(
                      width: 150,
                      height: 80,
                      child: Image.asset(
                        'assets/images/splash_logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 36),
                    const Text(
                      'Exclusive matchmaking',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                        color: WedlockExclusive.text,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Introductions made by a person, and priority placement in searches. Entry is by criteria.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: WedlockExclusive.text,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'For members who meet the criteria. Introductions are made by a person, not by a list.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: WedlockExclusive.text,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            WedlockFooter(
              child: WedlockFooterButtons(
                primaryLabel: 'What Exclusive includes',
                onPrimary: () => Get.toNamed(RouteName.checkExclusiveScreen),
                surface: WedlockExclusive.page,
                onSurface: WedlockExclusive.buttonLabel,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
