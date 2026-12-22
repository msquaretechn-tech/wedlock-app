import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../resources/colors/app_color.dart';

class CustomTimePickerWidget extends StatelessWidget {
  final Color? borderColor;
  final Color? iconColor;
  final Color? pickerColor;

  CustomTimePickerWidget({super.key,
    this.borderColor,
    this.iconColor,
    this.pickerColor,
  });

  final TimePickerController timePickerController =
      Get.put(TimePickerController());

  @override
  Widget build(BuildContext context) {
    final Color effectiveContainerBorderColor =
        borderColor ?? AppColor.secondaryColor;
    final Color effectiveIconColor =
        iconColor ?? Colors.white;

    return Container(
      padding: const EdgeInsets.only(left: 20.0, right: 10),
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
              timePickerController.selectedTime.value.isEmpty
                  ? 'Time'
                  : timePickerController.selectedTime.value,
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
            IconButton(
              icon: Icon(Icons.access_time, color: effectiveIconColor),
              onPressed: () => _selectTime(context),
            ),
          ],
        );
      }),
    );
  }

  Future<void> _selectTime(BuildContext context) async {
    final Color effectivePickerColor = pickerColor ?? AppColor.secondaryColor;
    final ThemeData baseTheme = Theme.of(context);
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: Theme(
          data: baseTheme.copyWith(
            colorScheme: baseTheme.colorScheme.copyWith(
              primary: effectivePickerColor,
              onPrimary: Colors.white,
            ),
            timePickerTheme: baseTheme.timePickerTheme.copyWith(
              dialHandColor: effectivePickerColor,
              hourMinuteColor: WidgetStateColor.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? effectivePickerColor
                    : baseTheme.colorScheme.surfaceContainerHighest,
              ),
              hourMinuteTextColor: WidgetStateColor.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? Colors.white
                    : baseTheme.colorScheme.onSurface,
              ),
            ),
          ),
          child: child!,
        ),
      ),
    );

    if (pickedTime != null) {
      String formattedTime = _formatTimeOfDay(pickedTime);
      timePickerController.setSelectedTime(formattedTime);
    }
  }

  String _formatTimeOfDay(TimeOfDay timeOfDay) {
    final now = DateTime.now();
    final DateTime dateTime = DateTime(
        now.year, now.month, now.day, timeOfDay.hour, timeOfDay.minute);
    return DateFormat('HH:mm').format(dateTime); // 24-hour, e.g. 16:54
  }
}

class TimePickerController extends GetxController {
  var selectedTime = ''.obs;

  void setSelectedTime(String time) {
    selectedTime.value = time;
  }
}
