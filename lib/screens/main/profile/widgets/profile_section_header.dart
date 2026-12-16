import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../resources/assets/image_assets.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_toggle_button.dart';

/// Title row used inside the ExpansionTile of every Profile section:
/// title on the left, edit icon and visibility toggle on the right.
class ProfileSectionHeader extends StatelessWidget {
  const ProfileSectionHeader({
    super.key,
    required this.title,
    required this.accent,
    required this.onEdit,
  });

  final String title;
  final Color accent;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(title, style: getMediumStyle(color: accent, fontSize: 16)),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              button: true,
              label: 'Edit $title',
              child: GestureDetector(
                onTap: onEdit,
                child: SvgPicture.asset(
                  ImageAssets.editIcon,
                  colorFilter: ColorFilter.mode(accent, BlendMode.srcIn),
                ),
              ),
            ),
            const SizedBox(width: 20),
            CustomToggleButton(),
          ],
        ),
      ],
    );
  }
}
