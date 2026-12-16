// Tap-to-pick field for the profile edit pop-ups, styled like their
// dropdowns (40 high, grey border, rounded 10).

import 'package:flutter/material.dart';
import '../../app/app_size_config.dart';
import '../colors/app_color.dart';

class ProfilePickerField extends StatelessWidget {
  const ProfilePickerField({
    super.key,
    required this.hintText,
    required this.value,
    required this.onTap,
    this.icon = Icons.expand_more_rounded,
  });

  final String hintText;
  final String value;
  final VoidCallback onTap;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final bool has = value.isNotEmpty;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 40,
        width: AppSizes.blockSizeHorizontal * 90,
        padding: const EdgeInsets.only(left: 20, right: 12),
        decoration: BoxDecoration(
          color: AppColor.inactiveColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                has ? value : hintText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  color: has ? AppColor.blackColor : Colors.black38,
                ),
              ),
            ),
            Icon(icon, color: Colors.grey, size: 22),
          ],
        ),
      ),
    );
  }
}
