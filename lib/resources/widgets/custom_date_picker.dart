import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../resources/colors/app_color.dart';

class CustomDatePickerWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;

  CustomDatePickerWidget({super.key,
    this.borderColor,
    this.iconColor,
  });

  final DatePickerController datePickerController =
      Get.put(DatePickerController());

  @override
  Widget build(BuildContext context) {
    final Color effectiveContainerBorderColor =
        borderColor ?? AppColor.secondaryColor;
    final Color effectiveIconColor =
        iconColor ?? Colors.white; // Default color if not provided

    return Container(
      padding: const EdgeInsets.only(left: 20, right: 10),
      decoration: BoxDecoration(
        border: Border.all(color: effectiveContainerBorderColor, width: 1),
        color: AppColor.inactiveColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Obx(() {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              datePickerController.selectedDate.value.isEmpty
                  ? 'Date of birth'
                  : datePickerController.displayDate,
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
            IconButton(
              icon: Icon(Icons.calendar_today, color: effectiveIconColor),
              onPressed: () => _selectDate(context),
            ),
          ],
        );
      }),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    // Members must be 18 or over, so the latest selectable date is
    // today minus 18 years. Opens on the date already entered, if any.
    final DateTime now = DateTime.now();
    final DateTime latest = DateTime(now.year - 18, now.month, now.day);
    final DateTime? current =
        DateTime.tryParse(datePickerController.selectedDate.value);
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate:
          (current != null && !current.isAfter(latest)) ? current : latest,
      firstDate: DateTime(1900),
      lastDate: latest,
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      datePickerController.setSelectedDate(formattedDate);
    }
  }
}

class DatePickerController extends GetxController {
  /// Stored as yyyy-MM-dd, which is what the API receives.
  var selectedDate = ''.obs;

  /// Shown to the member as dd/MM/yyyy, matching the age-check screen.
  String get displayDate {
    final DateTime? d = DateTime.tryParse(selectedDate.value);
    return d == null ? selectedDate.value : DateFormat('dd/MM/yyyy').format(d);
  }

  @override
  void onInit() {
    super.onInit();
    _prefillFromAgeCheck();
  }

  /// The member already entered their date of birth on the
  /// "Before we start" age check, so carry it over instead of asking again.
  Future<void> _prefillFromAgeCheck() async {
    if (selectedDate.value.isNotEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final int? day = int.tryParse(prefs.getString('dob_day') ?? '');
    final int? month = int.tryParse(prefs.getString('dob_month') ?? '');
    final int? year = int.tryParse(prefs.getString('dob_year') ?? '');
    if (day == null || month == null || year == null) return;
    final DateTime dob = DateTime(year, month, day);
    // Guard against an invalid date such as 31/02 rolling over.
    if (dob.day != day || dob.month != month || dob.year != year) return;
    if (selectedDate.value.isEmpty) {
      selectedDate.value = DateFormat('yyyy-MM-dd').format(dob);
    }
  }

  void setSelectedDate(String date) {
    selectedDate.value = date;
  }
}
