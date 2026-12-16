import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../resources/colors/app_color.dart';
import '../../screens/controllers/drop_down_controller.dart';
import '../../screens/controllers/my_age_controller.dart';

class DropdownController extends GetxController {
  var selectedValue = ''.obs;
  var items = [
    "18",
    "19",
    "20",
    "21",
    "22",
    "23",
    "24",
    "25",
    "26",
    "27",
    "28",
    "29",
    "30",
    "31",
    "32",
    "33",
    "33",
    "34",
    "35"
  ].obs;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class CustomDropdownListWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;
  final Color dropDownColor;
  final Color hintColor;

  CustomDropdownListWidget(
      {super.key, this.borderColor,
      this.iconColor,
      this.dropDownColor = Colors.white,
      this.hintColor = Colors.white});

  final DropdownController dropdownController = Get.put(DropdownController());

  @override
  Widget build(BuildContext context) {
    final Color effectiveIconColor =
        iconColor ?? Colors.white;

    return Container(
      width: 200,
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
          color: AppColor.inactiveColor,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(width: 1, color: Colors.grey)),
      child: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(2),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white,
              hint:
                  Text('18', style: TextStyle(color: hintColor, fontSize: 16)),
              value: dropdownController.selectedValue.value.isEmpty
                  ? null
                  : dropdownController.selectedValue.value,
              icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
              iconSize: 24,
              elevation: 16,
              style: const TextStyle(color: AppColor.whiteColor),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  dropdownController.setSelected(newValue);
                }
              },
              selectedItemBuilder: (BuildContext context) {
                return dropdownController.items.map<Widget>((String value) {
                  return Center(
                    child: Text(
                      dropdownController.selectedValue.value,
                      style: TextStyle(color: dropDownColor, fontSize: 16),
                    ),
                  );
                }).toList();
              },
              items: dropdownController.items
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Text(
                      value,
                      style: const TextStyle(
                          color: AppColor.blackColor, fontSize: 16),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      }),
    );
  }
}

class FormDropdownListWidget1 extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;
  final Color dropDownColor;
  final Color hintColor;

  FormDropdownListWidget1({super.key,
    this.borderColor,
    this.iconColor,
    this.dropDownColor = Colors.white,
    this.hintColor = Colors.white,
  });

  final DropdownController dropdownController = Get.put(DropdownController());

  @override
  Widget build(BuildContext context) {
    final List<String> genderItems = [
      'Male',
      'Female',
    ];

    final Color effectiveContainerBorderColor =
        borderColor ?? AppColor.secondaryColor;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: effectiveContainerBorderColor, width: 0),
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          isExpanded: true,
          hint: Text(
            'Select Gender',
            style: TextStyle(
              color: hintColor, // Hint text color
              fontSize: 16,
              fontWeight: FontWeight.w400, // Hint text weight
            ),
          ),
          items: genderItems
              .map(
                (item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black, // Dropdown item text color
                      fontWeight: FontWeight.w400, // Dropdown item text weight
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            // Handle selection change if needed
          },
          iconStyleData: const IconStyleData(
            icon: Padding(
              padding: EdgeInsets.only(right: 20),
              child: Icon(
                Icons.keyboard_arrow_down,
                size: 20,
                color: Colors.white,
              ),
            ),
            iconSize: 24,
          ),
          dropdownStyleData: DropdownStyleData(
            decoration: BoxDecoration(
              color: AppColor.whiteColor,
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
      ),
    );
  }
}

class MyAgeDropdownListWidget extends StatelessWidget {
  final MyAgeController myAgeController;
  final Color? borderColor;
  final Color? iconColor;
  final String? defaultValue;

  const MyAgeDropdownListWidget({super.key,
    required this.myAgeController,
    this.borderColor,
    this.iconColor,
    this.defaultValue,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveContainerBorderColor =
        borderColor ?? AppColor.secondaryColor;
    final Color effectiveIconColor = iconColor ?? Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        border: Border.all(color: effectiveContainerBorderColor, width: 1),
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            dropdownColor: Colors.white,
            hint: Text(
              defaultValue!,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            value: myAgeController.selectedValue.value.isEmpty
                ? null
                : myAgeController.selectedValue.value,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: AppColor.secondaryColor),
            onChanged: (String? newValue) {
              if (newValue != null) {
                myAgeController.setSelected(newValue);
              }
            },
            borderRadius: BorderRadius.circular(16),
            selectedItemBuilder: (BuildContext context) {
              return myAgeController.items.map<Widget>((String value) {
                return Center(
                  child: Text(
                    myAgeController.selectedValue.value,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                );
              }).toList();
            },
            items: myAgeController.items
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Center(
                  child: Text(
                    value,
                    style: const TextStyle(
                        color: AppColor.blackColor, fontSize: 16),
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

class FromAgeDropdownListWidget extends StatelessWidget {
  final FromAgeController fromAgeController;
  final Color? borderColor;
  final Color? iconColor;
  final String? defaultValue;

  const FromAgeDropdownListWidget({super.key,
    required this.fromAgeController,
    this.borderColor,
    this.iconColor,
    this.defaultValue,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveContainerBorderColor =
        borderColor ?? AppColor.secondaryColor;
    final Color effectiveIconColor = iconColor ?? Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        border: Border.all(color: effectiveContainerBorderColor, width: 1),
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            dropdownColor: Colors.white,
            hint: Text(
              defaultValue!,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            value: fromAgeController.selectedValue.value.isEmpty
                ? null
                : fromAgeController.selectedValue.value,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: AppColor.secondaryColor),
            onChanged: (String? newValue) {
              if (newValue != null) {
                fromAgeController.fromAgeSetSelected(newValue);
              }
            },
            borderRadius: BorderRadius.circular(16),
            selectedItemBuilder: (BuildContext context) {
              return fromAgeController.items.map<Widget>((String value) {
                return Center(
                  child: Text(
                    fromAgeController.selectedValue.value,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                );
              }).toList();
            },
            items: fromAgeController.items
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Center(
                  child: Text(
                    value,
                    style: const TextStyle(
                        color: AppColor.blackColor, fontSize: 16),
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

class ToAgeDropdownListWidget extends StatelessWidget {
  final ToAgeController toAgeController;
  final Color? borderColor;
  final Color? iconColor;
  final String? defaultValue;

  const ToAgeDropdownListWidget({super.key,
    required this.toAgeController,
    this.borderColor,
    this.iconColor,
    this.defaultValue,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveContainerBorderColor =
        borderColor ?? AppColor.secondaryColor;
    final Color effectiveIconColor = iconColor ?? Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        border: Border.all(color: effectiveContainerBorderColor, width: 1),
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            dropdownColor: Colors.white,
            hint: Text(
              defaultValue!,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            value: toAgeController.selectedValue.value.isEmpty
                ? null
                : toAgeController.selectedValue.value,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: AppColor.secondaryColor),
            onChanged: (String? newValue) {
              if (newValue != null) {
                toAgeController.toAgeSetSelected(newValue);
              }
            },
            borderRadius: BorderRadius.circular(16),
            selectedItemBuilder: (BuildContext context) {
              return toAgeController.items.map<Widget>((String value) {
                return Center(
                  child: Text(
                    toAgeController.selectedValue.value,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                );
              }).toList();
            },
            items: toAgeController.items
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Center(
                  child: Text(
                    value,
                    style: const TextStyle(
                        color: AppColor.blackColor, fontSize: 16),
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

class IncomeDropdownListWidget extends StatelessWidget {
  final IncomeController incomeController;
  final Color? borderColor;
  final Color? iconColor;
  final String? defaultValue;

  const IncomeDropdownListWidget({super.key,
    required this.incomeController,
    this.borderColor,
    this.iconColor,
    this.defaultValue,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveContainerBorderColor = borderColor ?? Colors.grey;
    final Color effectiveIconColor =
        iconColor ?? Colors.black; // Default color if not provided

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        border: Border.all(color: effectiveContainerBorderColor, width: 1),
        color: AppColor.activeColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            isExpanded: true,
            dropdownColor: Colors.white,
            hint: Text(
              defaultValue ?? 'Income',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            value: incomeController.selectedValue.value.isEmpty
                ? null
                : incomeController.selectedValue.value,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: Colors.black),
            onChanged: (String? newValue) {
              if (newValue != null) {
                incomeController.setSelected(newValue);
              }
            },
            selectedItemBuilder: (BuildContext context) {
              return incomeController.items.map<Widget>((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    incomeController.selectedValue.value,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                );
              }).toList();
            },
            items: incomeController.items
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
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

class ReligionDropDownWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;

  ReligionDropDownWidget({super.key,
    this.borderColor,
    this.iconColor,
  });

  final DropdownController dropdownController = Get.put(DropdownController());

  @override
  Widget build(BuildContext context) {
    final Color effectiveContainerBorderColor =
        borderColor ?? AppColor.secondaryColor;
    final Color effectiveIconColor =
        iconColor ?? Colors.white; // Default color if not provided

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        border: Border.all(color: effectiveContainerBorderColor, width: 1),
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(2),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white,
              hint: const Text('Select',
                  style: TextStyle(
                      color: WedlockPalette.gray550,
                      fontSize: 16,
                      fontWeight: FontWeight.w400)),
              value: dropdownController.selectedValue.value.isEmpty
                  ? null
                  : dropdownController.selectedValue.value,
              icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
              iconSize: 24,
              elevation: 16,
              style: const TextStyle(color: AppColor.secondaryColor),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  dropdownController.setSelected(newValue);
                }
              },
              selectedItemBuilder: (BuildContext context) {
                return dropdownController.items.map<Widget>((String value) {
                  return Center(
                    child: Text(
                      dropdownController.selectedValue.value,
                      style: const TextStyle(
                          color: WedlockPalette.gray700,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    ),
                  );
                }).toList();
              },
              items: dropdownController.items
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Text(
                      value,
                      style: const TextStyle(
                          color: AppColor.blackColor, fontSize: 14),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      }),
    );
  }
}
