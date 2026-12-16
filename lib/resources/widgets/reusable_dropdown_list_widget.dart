import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../colors/app_color.dart';

class ReusableDropdownListWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;
  final Color dropDownColor;
  final Color hintColor;
  final List<String> items;
  final String hintText;
  final RxString selectedValue;
  final Function(String?)? onChanged;

  const ReusableDropdownListWidget({super.key,
    this.borderColor,
    this.iconColor,
    this.dropDownColor = Colors.white,
    this.hintColor = Colors.white,
    required this.items,
    required this.selectedValue,
    required this.hintText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveContainerBorderColor =
        borderColor ?? AppColor.secondaryColor;
    final Color effectiveIconColor = iconColor ?? Colors.white;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(width: 1, color: effectiveContainerBorderColor),
      ),
      child: Obx(() {
        return DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            isExpanded: true,
            dropdownColor: Colors.white,
            hint: Text(hintText,
                style: TextStyle(color: hintColor, fontSize: 16)),
            value: items.contains(selectedValue.value)
                ? selectedValue.value
                : null,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: AppColor.blackColor, fontSize: 16),
            borderRadius: const BorderRadius.all(Radius.circular(16)),
            onChanged: (String? newValue) {
              if (newValue != null) {
                selectedValue.value = newValue;
                if (onChanged != null) onChanged!(newValue);
              }
            },
            items: items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: double.infinity),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Text(
                      value,
                      style:
                          const TextStyle(color: AppColor.blackColor, fontSize: 16),
                      overflow: TextOverflow.ellipsis, // Handles long text
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }),
    );
  }
}
