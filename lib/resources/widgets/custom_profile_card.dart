import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:wedlock_application/resources/colors/app_color.dart';
import '../../app/app_size_config.dart';

/// Profile card in the Discover / Connections grids.
///
/// Type scale (fixed — the card has a fixed aspect ratio, so it does not
/// follow the system font size):
///   name        15 / w700
///   age, tags   12 / w600
///   details     12 / w400, 85% white
class CustomCard extends StatelessWidget {
  final String? userName;
  final String? userType;
  final double? padding;
  final Color? color;
  final String? age;
  final String? proffesion;
  final String? state;
  final String? religion;
  final String? match_percentage;
  final String? imageUrl;
  final double? height;
  final Color? userStatusColor;
  final Color? favColor;
  final double? sigmaX;
  final double? sigmaY;

  final VoidCallback? onPressedStar;
  final VoidCallback? onPressedProfile;

  const CustomCard({
    super.key,
    this.userName,
    this.userType,
    this.userStatusColor,
    this.padding,
    this.color,
    this.height,
    this.proffesion,
    this.religion,
    this.state,
    this.age,
    this.imageUrl,
    this.onPressedStar,
    this.onPressedProfile,
    this.match_percentage = "00.00% match",
    this.favColor = Colors.white,
    this.sigmaX = 8,
    this.sigmaY = 8,
  });

  static const Color _detail = WedlockPalette.white85; // 85% white

  /// "Victoria, Australia" -> "Victoria". Almost every member is in
  /// Australia, so the country only costs width; other countries stay.
  String get _location {
    final String s = (state ?? '').trim();
    final List<String> parts = s
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty && e.toLowerCase() != 'null')
        .toList();
    if (parts.isEmpty) return '';
    if (parts.length > 1 && parts.last.toLowerCase() == 'australia') {
      parts.removeLast();
    }
    return parts.join(', ');
  }

  Widget _pill(String text, {required Color background}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Text(
        text,
        maxLines: 1,
        style: const TextStyle(
          fontSize: 11,
          height: 1.2,
          fontWeight: FontWeight.w600,
          color: AppColor.whiteColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final double radius = AppSizes.blockSizeHorizontal * 4;
    final String location = _location;
    final String faith = (religion ?? '').trim();
    final String job = (proffesion ?? '').trim();

    return MediaQuery.withNoTextScaling(
      child: GestureDetector(
        onTap: onPressedProfile,
        child: Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: padding!),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(radius),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ImageFiltered(
                    imageFilter:
                        ImageFilter.blur(sigmaX: sigmaX!, sigmaY: sigmaY!),
                    child: (imageUrl != null && imageUrl!.startsWith('http'))
                        ? Image.network(imageUrl!, fit: BoxFit.cover)
                        : Image.asset(
                            (imageUrl != null && imageUrl!.isNotEmpty)
                                ? imageUrl!
                                : 'assets/images/avatar.jpg',
                            fit: BoxFit.cover,
                          ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Top: plan badge + favourite star
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 8, 4, 0),
                        child: Row(
                          children: [
                            _pill(userType ?? 'Standard',
                                background:
                                    (color ?? Colors.black).withOpacity(0.85)),
                            const Spacer(),
                            IconButton(
                              onPressed: onPressedStar,
                              tooltip: 'Favourite',
                              padding: EdgeInsets.zero,
                              visualDensity: VisualDensity.compact,
                              constraints: const BoxConstraints(
                                  minWidth: 40, minHeight: 40),
                              icon: Icon(Icons.star,
                                  color: favColor, size: 26),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // Match %
                      Padding(
                        padding: const EdgeInsets.only(right: 8, bottom: 6),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _pill(match_percentage ?? '',
                              background: Colors.black.withOpacity(0.45)),
                        ),
                      ),
                      // Info panel
                      Container(
                        color: Colors.black.withOpacity(0.75),
                        padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    (userName != null &&
                                            userName!.trim().isNotEmpty)
                                        ? userName!.trim()
                                        : 'Anonymous',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: AppColor.whiteColor,
                                      fontSize: 15,
                                      height: 1.2,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  age ?? '',
                                  maxLines: 1,
                                  style: const TextStyle(
                                    color: AppColor.whiteColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.verified,
                                    size: 14, color: AppColor.whiteColor),
                                const Spacer(),
                                Container(
                                  width: 9,
                                  height: 9,
                                  decoration: BoxDecoration(
                                    color: userStatusColor ?? Colors.grey,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                            if (job.isNotEmpty) ...[
                              const SizedBox(height: 3),
                              Text(
                                job,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: _detail,
                                  fontSize: 12,
                                  height: 1.25,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                            if (location.isNotEmpty || faith.isNotEmpty) ...[
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  if (location.isNotEmpty) ...[
                                    const Icon(Icons.location_on_outlined,
                                        size: 13, color: _detail),
                                    const SizedBox(width: 2),
                                    Flexible(
                                      child: Text(
                                        location,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: _detail,
                                          fontSize: 12,
                                          height: 1.25,
                                        ),
                                      ),
                                    ),
                                  ],
                                  if (location.isNotEmpty && faith.isNotEmpty)
                                    const Text('  ·  ',
                                        style: TextStyle(
                                            color: _detail, fontSize: 12)),
                                  if (faith.isNotEmpty)
                                    Flexible(
                                      child: Text(
                                        faith,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: _detail,
                                          fontSize: 12,
                                          height: 1.25,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
