import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:wedlock_application/resources/colors/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReusableTextFieldWidget extends StatelessWidget {
  final String hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final TextEditingController controller;
  final bool isPassword;
  final double? width;
  final double? height;
  final bool isMultiline;
  final Color? borderColor;

  const ReusableTextFieldWidget({super.key,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    required this.controller,
    this.isPassword = false,
    this.width,
    this.height,
    this.isMultiline = false,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveBorderColor = borderColor ?? Colors.white;
    final RxBool isObscured = isPassword.obs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: width,
          height: height,
          child: TextFormField(
            controller: controller,
            obscureText: isPassword ? isObscured.value : false,
            maxLines: isMultiline ? null : 1,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColor.activeColor,
              hintStyle: const TextStyle(
                  color: WedlockPalette.gray500,
                  fontSize: 15,
                  fontWeight: FontWeight.w400),
              hintText: hintText,
              prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
              suffixIcon: isPassword
                  ? IconButton(
                      icon: Icon(isObscured.value
                          ? Icons.visibility
                          : Icons.visibility_off),
                      onPressed: () {
                        isObscured.value = !isObscured.value;
                      },
                    )
                  : (suffixIcon != null ? Icon(suffixIcon) : null),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: effectiveBorderColor, width: 1),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: effectiveBorderColor, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: effectiveBorderColor, width: 1),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 15.0, horizontal: 12.0),
            ),
          ),
        ),
      ],
    );
  }
}
