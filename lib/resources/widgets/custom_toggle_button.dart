import 'package:flutter/material.dart';
import '../../resources/colors/app_color.dart';

class CustomToggleButton extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const CustomToggleButton({
    super.key,
    this.initialValue = false,
    this.onChanged,
  });

  @override
  State<CustomToggleButton> createState() => _CustomToggleButtonState();
}

class _CustomToggleButtonState extends State<CustomToggleButton> {
  late bool _isToggled = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: SizedBox(
        height: 10,
        width: 30,
        child: Center(
          child: Switch(
            onChanged: (value) {
              setState(() => _isToggled = value);
              widget.onChanged?.call(value);
            },
            activeTrackColor: AppColor.secondaryColor,
            inactiveThumbColor: AppColor.secondaryColor,
            activeColor: Colors.white,
            inactiveTrackColor: AppColor.whiteColor,
            value: _isToggled,
          ),
        ),
      ),
    );
  }
}
