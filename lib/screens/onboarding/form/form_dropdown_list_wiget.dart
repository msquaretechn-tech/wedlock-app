import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/data/australian_visa_subclasses.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/profile_options.dart';
import '../../controllers/dropdown_data_controller.dart';

class CasteDropdownListWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;
  final Color dropDownColor;
  final Color hintColor;

  CasteDropdownListWidget(
      {super.key, this.borderColor,
      this.iconColor,
      this.dropDownColor = Colors.white,
      this.hintColor = Colors.white});

  final CasteController dropdownController = Get.put(CasteController());

  @override
  Widget build(BuildContext context) {
    final Color effectiveIconColor =
        iconColor ?? Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(2),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white,
              hint: Text('Caste',
                  style: TextStyle(color: hintColor, fontSize: 16)),
              value: dropdownController.items
                      .contains(dropdownController.selectedValue.value)
                  ? dropdownController.selectedValue.value
                  : null,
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

class CommunityDropdownWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;
  final Color dropDownColor;
  final Color hintColor;

  CommunityDropdownWidget(
      {super.key, this.borderColor,
      this.iconColor,
      this.dropDownColor = Colors.white,
      this.hintColor = Colors.white});

  final CommunityController dropdownController = Get.put(CommunityController());

  @override
  Widget build(BuildContext context) {
    final Color effectiveIconColor =
        iconColor ?? Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(2),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white,
              hint: Text('Community',
                  style: TextStyle(color: hintColor, fontSize: 16)),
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

class ReligionDropdownWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;
  final Color dropDownColor;
  final Color hintColor;

  ReligionDropdownWidget(
      {super.key, this.borderColor,
      this.iconColor,
      this.dropDownColor = Colors.white,
      this.hintColor = Colors.white});

  final ReligionController dropdownController = Get.put(ReligionController());

  @override
  Widget build(BuildContext context) {
    final Color effectiveIconColor =
        iconColor ?? Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(2),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white,
              hint: Text('Religion',
                  style: TextStyle(color: hintColor, fontSize: 16)),
              value: dropdownController.items
                      .contains(dropdownController.selectedValue.value)
                  ? dropdownController.selectedValue.value
                  : null,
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

class FormMaritalStatusDropdownWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;
  final Color dropDownColor;
  final Color hintColor;

  FormMaritalStatusDropdownWidget(
      {super.key, this.borderColor,
        this.iconColor,
        this.dropDownColor = Colors.white,
        this.hintColor = Colors.white});

  final FormMaritalStatusController dropdownController = Get.put(FormMaritalStatusController());

  @override
  Widget build(BuildContext context) {
    final Color effectiveIconColor =
        iconColor ?? Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(2),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white,
              hint: Text('Marital status',
                  style: TextStyle(color: hintColor, fontSize: 16)),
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

class FormNosOfChildrenDropdownWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;
  final Color dropDownColor;
  final Color hintColor;

  FormNosOfChildrenDropdownWidget(
      {super.key, this.borderColor,
        this.iconColor,
        this.dropDownColor = Colors.white,
        this.hintColor = Colors.white});

  final FormNosOfChildrenController dropdownController = Get.put(FormNosOfChildrenController());

  @override
  Widget build(BuildContext context) {
    final Color effectiveIconColor =
        iconColor ?? Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(2),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white,
              hint: Text('Number of children',
                  style: TextStyle(color: hintColor, fontSize: 16)),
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

class FormQualificationDropdownWidget extends StatelessWidget {
  final FormQualificationController controller;
  final Color? borderColor;
  final Color? iconColor;
  final String? defaultValue;

  const FormQualificationDropdownWidget({super.key,
    required this.controller,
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
              defaultValue ?? 'Highest qualification',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            value: controller.items.contains(controller.selectedValue.value)
                ? controller.selectedValue.value
                : null,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: Colors.black),
            onChanged: (String? newValue) {
              if (newValue != null) {
                controller.setSelected(newValue);
              }
            },
            selectedItemBuilder: (BuildContext context) {
              return controller.items.map<Widget>((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    controller.selectedValue.value,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                );
              }).toList();
            },
            items: controller.items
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
class FormWorkingStatusDropdownWidget extends StatelessWidget {
  final FormWorkingStatusController controller;
  final Color? borderColor;
  final Color? iconColor;
  final String? defaultValue;

  const FormWorkingStatusDropdownWidget({super.key,
    required this.controller,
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
              defaultValue ?? 'Highest qualification',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            value: controller.items.contains(controller.selectedValue.value)
                ? controller.selectedValue.value
                : null,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: Colors.black),
            onChanged: (String? newValue) {
              if (newValue != null) {
                controller.setSelected(newValue);
              }
            },
            selectedItemBuilder: (BuildContext context) {
              return controller.items.map<Widget>((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    controller.selectedValue.value,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                );
              }).toList();
            },
            items: controller.items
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
class FormOccupationDropdownWidget extends StatelessWidget {
  final FormOccupationController controller;
  final Color? borderColor;
  final Color? iconColor;
  final String? defaultValue;

  const FormOccupationDropdownWidget({super.key,
    required this.controller,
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
              defaultValue ?? 'Highest qualification',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            value: controller.items.contains(controller.selectedValue.value)
                ? controller.selectedValue.value
                : null,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: Colors.black),
            onChanged: (String? newValue) {
              if (newValue != null) {
                controller.setSelected(newValue);
              }
            },
            selectedItemBuilder: (BuildContext context) {
              return controller.items.map<Widget>((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    controller.selectedValue.value,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                );
              }).toList();
            },
            items: controller.items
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

class FormCitizenDropdownWidget extends StatelessWidget {
  final FormCityzenController controller;
  final Color? borderColor;
  final Color? iconColor;
  final String? defaultValue;

  const FormCitizenDropdownWidget({super.key,
    required this.controller,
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
              defaultValue ?? 'Highest qualification',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            value: controller.items.contains(controller.selectedValue.value)
                ? controller.selectedValue.value
                : null,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: Colors.black),
            onChanged: (String? newValue) {
              if (newValue != null) {
                controller.setSelected(newValue);
              }
            },
            selectedItemBuilder: (BuildContext context) {
              return controller.items.map<Widget>((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    controller.selectedValue.value,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                );
              }).toList();
            },
            items: controller.items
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
class FormVisaStatusDropdownWidget extends StatelessWidget {
  final FormVisaStatusController controller;
  final Color? borderColor;
  final Color? iconColor;
  final String? defaultValue;

  const FormVisaStatusDropdownWidget({super.key,
    required this.controller,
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
              defaultValue ?? 'Highest qualification',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            value: controller.items.contains(controller.selectedValue.value)
                ? controller.selectedValue.value
                : null,
            icon: Icon(Icons.expand_more_rounded, color: effectiveIconColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: Colors.black),
            onChanged: (String? newValue) {
              if (newValue != null) {
                controller.setSelected(newValue);
              }
            },
            selectedItemBuilder: (BuildContext context) {
              return controller.items.map<Widget>((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    controller.selectedValue.value,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                );
              }).toList();
            },
            items: controller.items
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

class FormQualificationController extends GetxController {
  var selectedValue = ''.obs;
  RxList<String> get items => DropdownDataController.instance.qualificationList;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class FormOccupationController extends GetxController {
  var selectedValue = ''.obs;
  RxList<String> get items => DropdownDataController.instance.occupationList;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class FormWorkingStatusController extends GetxController {
  var selectedValue = ''.obs;
  var items = <String>[
    'Employed',
    'Self-Employed',
    'Business Owner',
    'Freelancer',
    'Student',
    'Homemaker',
    'Not Working',
    'Retired',
    'Other',
  ].obs;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class FormCityzenController extends GetxController {
  var selectedValue = ''.obs;
  RxList<String> get items => DropdownDataController.instance.citizenshipList;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}
class FormVisaStatusController extends GetxController {
  var selectedValue = ''.obs;
  var items = australianVisaStatuses.map((v) => v.label).toList().obs;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class CasteController extends GetxController {
  var selectedValue = ''.obs;
  RxList<String> get items => DropdownDataController.instance.casteList;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class CommunityController extends GetxController {
  var selectedValue = ''.obs;
  var items = ProfileOptions.ethnicity.toList().obs;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class ReligionController extends GetxController {
  var selectedValue = ''.obs;
  RxList<String> get items => DropdownDataController.instance.religionList;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class FormMaritalStatusController extends GetxController {
  var selectedValue = ''.obs;
  var items = ProfileOptions.maritalStatus.toList().obs;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class FormNosOfChildrenController extends GetxController {
  var selectedValue = ''.obs;
  var items = [ '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8'].obs;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}


