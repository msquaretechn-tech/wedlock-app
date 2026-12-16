import 'package:flutter/material.dart';

class CustomLogoRow extends StatelessWidget {
  final bool showBackArrow;

  const CustomLogoRow({super.key, this.showBackArrow = true});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showBackArrow)
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Padding(
              padding: EdgeInsets.only(left: 8.0),
              child: Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
        const Spacer(),
        Padding(
          padding: EdgeInsets.only(right: showBackArrow ? 40 : 0, top: 20),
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
        const Spacer(),
      ],
    );
  }
}
