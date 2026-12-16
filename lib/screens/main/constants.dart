import 'package:flutter/material.dart';
import '../../screens/main/chat/chat_screen.dart';
import '../../screens/main/discover/discover_screen.dart';
import '../../screens/main/home/home_screen.dart';
import '../plan/plan_and_billing_screen.dart';
import 'profile/my_profile_screen.dart';
import '../../app/app_size_config.dart';

List<Widget> screens = [
  const HomeScreen(),
  const DiscoverScreen(),
  ChatScreen(),
  const MyProfileScreen(),
  const PlanAndBillingScreen(showBack: false),
];

double animatedPositionedLEftValue(int currentIndex) {
  // Six 13-wide buttons spaced evenly (spaceAround) inside the bar; the
  // selection circle is ~12 wide, so left = button centre - 6.
  const double first = 4.08;
  const double step = 14.17;
  if (currentIndex < 0 || currentIndex > 5) return 0;
  return AppSizes.blockSizeHorizontal * (first + step * currentIndex);
}

final List<Color> gradient = [
  Colors.yellow.withOpacity(0.8),
  Colors.yellow.withOpacity(0.5),
  Colors.transparent
];
