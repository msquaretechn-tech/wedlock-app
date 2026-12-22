import 'package:flutter/material.dart';

import '../strings/app_strings.dart';

class CustomLogoRow extends StatelessWidget {
  final bool showBackArrow;

  const CustomLogoRow({super.key, this.showBackArrow = true});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 100,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // The logo stays centred whether or not the back button is shown.
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Container(
              width: 150,
              height: 80,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/splash_logo.png'),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          if (showBackArrow)
            Align(
              alignment: Alignment.topLeft,
              child: TextButton.icon(
                onPressed: () => Navigator.of(context).maybePop(),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  minimumSize: const Size(48, 48),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: const Icon(Icons.arrow_back, size: 20),
                label: const Text(
                  AppStrings.back,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
