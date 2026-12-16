import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:wedlock_application/resources/colors/app_color.dart';
import 'package:wedlock_application/resources/widgets/custom_button.dart';
import 'package:wedlock_application/utils/utils.dart';
import '../../app/app_size_config.dart';

class CustomCard2X21 extends StatelessWidget {
  final String? userName;
  final String? userType;
  final double? padding;
  final Color? color;
  final double? height;
  final String? age;
  final String? proffesion;
  final String? state;
  final String? religion;
  final String? matchPercentage;
  final String? imageUrl;
  final VoidCallback? onPressedStar;
  final VoidCallback? onPressedProfile;
  final Color? favColor;

  const CustomCard2X21({super.key,
    this.userName,
    this.userType,
    this.color,
    this.padding,
    this.height,
    this.proffesion,
    this.religion,
    this.state,
    this.age,
    this.imageUrl,
    this.onPressedStar,
    this.onPressedProfile,
    this.matchPercentage = "00.00% match",
    this.favColor = Colors.white
  });

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    return GestureDetector(
      onTap: onPressedProfile,
      child: Container(
        height: 500,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppSizes.blockSizeHorizontal * 4),
        ),
        child: Padding(
          padding: EdgeInsets.only(top: padding!),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.circular(AppSizes.blockSizeHorizontal * 4),
              image: DecorationImage(
                image: (imageUrl != null && imageUrl!.startsWith('http'))
                    ? NetworkImage(imageUrl!) as ImageProvider
                    : AssetImage(
                        (imageUrl != null && imageUrl!.isNotEmpty)
                            ? imageUrl!
                            : 'assets/images/avatar.jpg',
                      ),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: AppSizes.blockSizeHorizontal * 2,
                      top: AppSizes.blockSizeHorizontal * 2),
                  child: Row(
                    children: [
                      Container(
                        height: AppSizes.blockSizeHorizontal * 6,
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(40.0),
                          border: Border.all(
                            color: Colors.white,
                          ),
                        ),
                        child:  Center(
                          child: Text(
                            userType!,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: AppSizes.blockSizeHorizontal * 17),
                      GestureDetector(
                          onTap: onPressedStar,
                          child: Icon(
                            Icons.star,
                            color: favColor,
                            size: AppSizes.blockSizeHorizontal * 7,
                          )),
                    ],
                  ),
                ),
                SizedBox(height: height),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      height: AppSizes.blockSizeHorizontal * 5,
                      padding: const EdgeInsets.only(left: 4, right: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(40.0),
                        border: Border.all(
                          color: Colors.white,
                        ),
                      ),
                      child: Text(
                        matchPercentage!,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppSizes.blockSizeHorizontal * 1.2),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.8),
                    borderRadius: BorderRadius.only(
                      bottomLeft:
                      Radius.circular(AppSizes.blockSizeVertical * 2),
                      bottomRight:
                      Radius.circular(AppSizes.blockSizeVertical * 2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            left: AppSizes.blockSizeVertical * 1),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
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
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    age!,
                                    style: const TextStyle(
                                        color: AppColor.whiteColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.check_circle,
                                    size: 14,
                                    color: AppColor.whiteColor,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0 ,right: 8),
                              child: Icon(
                                Icons.circle,
                                color: Colors.cyan,
                                size: AppSizes.blockSizeHorizontal * 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            left: AppSizes.blockSizeVertical * 1),
                        child: Text(
                          proffesion!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: AppColor.whiteColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(
                                AppSizes.blockSizeHorizontal * 2),
                            child: CustomButton(
                              label: state!,
                              onPressed: () {},
                              textColor: AppColor.whiteColor,
                              backgroundColor: Colors.grey,
                              width: AppSizes.blockSizeHorizontal * 25,
                              height: AppSizes.blockSizeHorizontal * 5,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Text(
                                religion!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: AppColor.whiteColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class CustomCard2X2 extends StatelessWidget {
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

  const CustomCard2X2({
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
    this.sigmaY = 8

  });

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);

    return GestureDetector(
      onTap: onPressedProfile,
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppSizes.blockSizeHorizontal * 4),
        ),
        child: Padding(
          padding: EdgeInsets.only(top: padding!),
          child: Stack(
            children: [
              // Blurred Foreground Image
              ClipRRect(
                borderRadius:
                BorderRadius.circular(AppSizes.blockSizeHorizontal * 4),
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: sigmaX!, sigmaY: sigmaY!),
                  child: (imageUrl != null && imageUrl!.startsWith('http'))
                      ? Image.network(
                          imageUrl!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        )
                      : Image.asset(
                          (imageUrl != null && imageUrl!.isNotEmpty)
                              ? imageUrl!
                              : 'assets/images/avatar.jpg',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                ),
              ),

              // Overlay Content
              Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        left: AppSizes.blockSizeHorizontal * 2,
                        right: AppSizes.blockSizeHorizontal * 2,
                        top: AppSizes.blockSizeHorizontal * 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: AppSizes.blockSizeHorizontal * 6,
                          padding: const EdgeInsets.only(left: 8, right: 8),
                          decoration: BoxDecoration(
                            color: (color ?? Colors.black).withOpacity(0.85),
                            borderRadius: BorderRadius.circular(40.0),
                            border: Border.all(
                              color: Colors.white,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              userType!,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColor.whiteColor,
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: onPressedStar,
                          child: Icon(
                            Icons.star,
                            color: favColor,
                            size: AppSizes.blockSizeHorizontal * 7,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        height: AppSizes.blockSizeHorizontal * 5,
                        padding: const EdgeInsets.only(left: 4, right: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(40.0),
                          border: Border.all(
                            color: Colors.white,
                          ),
                        ),
                        child: Text(
                          match_percentage!,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColor.whiteColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSizes.blockSizeHorizontal * 1),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.8),
                      borderRadius: BorderRadius.only(
                        bottomLeft:
                        Radius.circular(AppSizes.blockSizeVertical * 2),
                        bottomRight:
                        Radius.circular(AppSizes.blockSizeVertical * 2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                              left: AppSizes.blockSizeVertical * 1),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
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
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      age!,
                                      style: const TextStyle(
                                          color: AppColor.whiteColor,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    const SizedBox(width: 4),
                                    const Icon(
                                      Icons.check_circle,
                                      size: 14,
                                      color: AppColor.whiteColor,
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.circle,
                                  color: userStatusColor,
                                  size: AppSizes.blockSizeHorizontal * 3,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                              left: AppSizes.blockSizeVertical * 1,
                              right: AppSizes.blockSizeVertical * 1),
                          child: Text(
                            proffesion!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: AppColor.whiteColor,
                                fontSize:
                                AppSizes.blockSizeHorizontal * 3),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(
                                  AppSizes.blockSizeHorizontal * 2),
                              child: CustomButton(
                                label: state!,
                                onPressed: () {},
                                textColor: AppColor.whiteColor,
                                backgroundColor: Colors.grey,
                                width:
                                AppSizes.blockSizeHorizontal * 25,
                                height:
                                AppSizes.blockSizeHorizontal * 5,
                                fontSize:
                                AppSizes.blockSizeHorizontal * 3,
                                fontWeight: FontWeight.w200,
                              ),
                            ),
                            Flexible(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Text(
                                  religion!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: AppColor.whiteColor,
                                      fontSize:
                                      AppSizes.blockSizeHorizontal * 3),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


