import 'package:wedlock_application/resources/colors/app_color.dart';
import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final TextEditingController controller;
  final RxString errorText;
  final Function(String) validator;
  final bool isPassword;
  final double? width;
  final double? height;
  final bool isMultiline;
  final Color? borderColor;
  final Color backgroundColor;
  final Color textColor;
  final Color hintColor;

  const CustomTextField({super.key,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    required this.controller,
    required this.errorText,
    required this.validator,
    this.isPassword = false,
    this.width,
    this.height,
    this.isMultiline = false,
    this.borderColor,
    this.hintColor = WedlockPalette.gray500,
    this.textColor = Colors.black,
    this.backgroundColor = AppColor.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveBorderColor = borderColor ?? Colors.white;

    final RxBool isObscured = isPassword.obs;

    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0, right: 8),
              child: SizedBox(
                width: width,
                height: height,
                child: TextFormField(
                  controller: controller,
                  obscureText: isPassword ? isObscured.value : false,
                  maxLines: isMultiline ? null : 1,
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: backgroundColor,
                    hintStyle: TextStyle(
                        color: hintColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w400),
                    hintText: hintText,
                    prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
                    suffixIcon: isPassword
                        ? IconButton(
                            icon: Icon(
                              isObscured.value
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () {
                              isObscured.value = !isObscured.value;
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:
                          BorderSide(color: effectiveBorderColor, width: 1),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:
                          BorderSide(color: effectiveBorderColor, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:
                          BorderSide(color: effectiveBorderColor, width: 1),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 12.0),
                  ),
                  onChanged: validator,
                ),
              ),
            ),
            if (errorText.value.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0, left: 9, right: 9),
                child: Text(
                  errorText.value,
                  style: const TextStyle(
                      color: Colors.pinkAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ));
  }
}

class CustomTextField1 extends StatelessWidget {
  final String hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final TextEditingController controller;
  final RxString errorText;
  final Function(String) validator;
  final bool isPassword;
  final double? width;
  final double? height;
  final bool isMultiline;
  final Color? borderColor;

  const CustomTextField1({super.key,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    required this.controller,
    required this.errorText,
    required this.validator,
    this.isPassword = false,
    this.width,
    this.height,
    this.isMultiline = false,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveContainerBorderColor =
        borderColor ?? Colors.white; // Default color if not provided

    final RxBool isObscured = isPassword.obs;
    return Obx(() => Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            border: Border.all(color: effectiveContainerBorderColor, width: 1),
            borderRadius: BorderRadius.circular(10),
            color: AppColor.activeColor, // Semi-transparent white
          ),
          child: TextFormField(
            controller: controller,
            obscureText: isPassword ? isObscured.value : false,
            maxLines: isMultiline ? null : 1,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 8),
              hintStyle: const TextStyle(
                  color: WedlockPalette.gray500,
                  fontSize: 15,
                  fontWeight: FontWeight.w400),
              hintText: hintText,
              prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
              suffixIcon: isPassword
                  ? IconButton(
                      icon: Icon(
                        isObscured.value
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        isObscured.value = !isObscured.value;
                      },
                    )
                  : null,
              border: const OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
              errorText: errorText.value.isEmpty ? null : errorText.value,
            ),
            onChanged: validator,
          ),
        ));
  }
}
