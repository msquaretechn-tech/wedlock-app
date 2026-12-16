import 'package:flutter/widgets.dart';

class AppSizes {
  static late double screenWidth;
  static late double screenHeight;
  static late double blockSizeHorizontal;
  static late double blockSizeVertical;

  void init(BuildContext context) {
    // MediaQuery.sizeOf, NOT MediaQuery.of: .of subscribes the calling
    // screen to every MediaQuery change, including the keyboard's
    // viewInsets, so the whole screen rebuilt on every frame of the
    // keyboard animation (~60 times a second). That was the keyboard lag.
    // sizeOf only rebuilds when the screen size itself changes.
    final Size size = MediaQuery.sizeOf(context);
    screenWidth = size.width;
    screenHeight = size.height;
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;
  }
}
