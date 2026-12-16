import 'package:flutter/material.dart';
import '../../app/app_size_config.dart';

class BottomNavBTN extends StatelessWidget {
  final Function(int) onPressed;
  final Widget icon;
  final int index;
  final int currentIndex;

  const BottomNavBTN({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.index,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    return InkWell(
      onTap: () {
        onPressed(index);
      },
      child: Container(
        height: AppSizes.blockSizeHorizontal * 13,
        width: AppSizes.blockSizeHorizontal * 13,
        decoration: const BoxDecoration(
          color: Colors.transparent,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedOpacity(
                opacity: (currentIndex == index) ? 0.9 : 0.9,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeIn,
                child: icon),
          ],
        ),
      ),
    );
  }
}
