import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:wedlock_application/resources/colors/app_color.dart';
import 'package:wedlock_application/resources/widgets/custom_button.dart';
import 'package:wedlock_application/utils/utils.dart';
import '../../app/app_size_config.dart';


class OneProfileCardForIOS1 extends StatelessWidget {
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
  //final String imageUrl;
  final VoidCallback? onPressedStar;
  final VoidCallback? onPressedProfile;
  final Color? favColor;


  const OneProfileCardForIOS1({super.key,
    this.userName,
    this.userType,
    this.height,
    this.padding,
    this.color,
    this.proffesion,
    this.religion,
    this.state,
    this.age,
    this.imageUrl,
    this.onPressedStar,
    this.onPressedProfile,
    this.matchPercentage = "00.00% match",
    this.favColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);

    return MediaQuery.withNoTextScaling(child: GestureDetector(
      onTap: onPressedProfile,
      child: Container(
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
                image: NetworkImage(imageUrl!),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: AppSizes.blockSizeHorizontal * 4,
                      top: AppSizes.blockSizeHorizontal * 4,
                      right: AppSizes.blockSizeHorizontal * 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        height: AppSizes.blockSizeHorizontal * 8,
                        width: AppSizes.blockSizeHorizontal * 30,
                        padding: const EdgeInsets.only(left: 4, right: 4),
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
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: AppSizes.blockSizeHorizontal * 43),
                      GestureDetector(
                          onTap: onPressedStar,
                          child: Icon(
                            Icons.star,
                            color: favColor,
                            size: AppSizes.blockSizeHorizontal * 10,
                          )),
                    ],
                  ),
                ),
                SizedBox(height: height),
                Padding(
                  padding:
                  EdgeInsets.only(left: AppSizes.blockSizeHorizontal * 55),
                  child: Container(
                    height: AppSizes.blockSizeHorizontal * 8,
                    width: AppSizes.blockSizeHorizontal * 30,
                    padding: const EdgeInsets.only(left: 4, right: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(40.0),
                      border: Border.all(
                        color: Colors.white,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        matchPercentage!,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppSizes.blockSizeHorizontal * 1),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.only(
                      bottomLeft:
                      Radius.circular(AppSizes.blockSizeVertical * 2),
                      bottomRight:
                      Radius.circular(AppSizes.blockSizeVertical * 2),
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            left: AppSizes.blockSizeVertical * 2,
                            top: AppSizes.blockSizeVertical * 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  Utils.truncateText(userName != null ? Utils.truncateText(userName!, 6) : 'Anonymous', 6),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(
                                      color: AppColor.whiteColor,
                                      fontSize: AppSizes.blockSizeHorizontal * 6),
                                ),
                                SizedBox(width: AppSizes.blockSizeHorizontal * 2),
                                Text(
                                  age!,
                                  style: TextStyle(
                                      color: AppColor.whiteColor,
                                      fontSize: AppSizes.blockSizeHorizontal * 4),
                                ),
                                SizedBox(width: AppSizes.blockSizeHorizontal * 2),
                                const SizedBox(
                                  height: 25,
                                  width: 25,
                                  child: Icon(
                                    Icons.check_circle,
                                    size: 20,
                                    color: AppColor.whiteColor,
                                  ),
                                ),
                              ],
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 20),
                                child: Icon(
                                  Icons.circle,
                                  color: Colors.cyan,
                                  size: AppSizes.blockSizeHorizontal * 4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: AppSizes.blockSizeVertical * 2),
                          child: Text(
                            proffesion!,
                            style: TextStyle(
                                color: AppColor.whiteColor,
                                fontSize: AppSizes.blockSizeHorizontal * 4,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(
                                AppSizes.blockSizeHorizontal * 3),
                            child: CustomButton(
                              label: state!,
                              onPressed: () {},
                              textColor: AppColor.whiteColor,
                              backgroundColor: Colors.grey,
                              borderRadius: 30,
                              width: AppSizes.blockSizeHorizontal * 30,
                              height: AppSizes.blockSizeHorizontal * 5,
                              fontSize: AppSizes.blockSizeHorizontal * 3,
                              fontWeight: FontWeight.w200,
                            ),
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Text(
                                religion!,
                                style: TextStyle(
                                    color: AppColor.whiteColor,
                                    fontSize: AppSizes.blockSizeHorizontal * 4),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.blockSizeVertical * 1.5,)
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}



class OneProfileCardForIOS extends StatelessWidget {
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

  const OneProfileCardForIOS({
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

    return MediaQuery.withNoTextScaling(child: GestureDetector(
      onTap: onPressedProfile,
      child: Container(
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
                  child: Image.network(
                    imageUrl!,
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
                        left: AppSizes.blockSizeHorizontal * 4,
                        top: AppSizes.blockSizeHorizontal * 4,
                        right: AppSizes.blockSizeHorizontal * 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          height: AppSizes.blockSizeHorizontal * 8,
                          width: AppSizes.blockSizeHorizontal * 30,
                          padding: const EdgeInsets.only(left: 4, right: 4),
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
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColor.whiteColor,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: AppSizes.blockSizeHorizontal * 43),
                        GestureDetector(
                            onTap: onPressedStar,
                            child: Icon(
                              Icons.star,
                              color: favColor,
                              size: AppSizes.blockSizeHorizontal * 10,
                            )),
                      ],
                    ),
                  ),

                  SizedBox(height: height),
                  Padding(
                    padding:
                    EdgeInsets.only(left: AppSizes.blockSizeHorizontal * 55),
                    child: Container(
                      height: AppSizes.blockSizeHorizontal * 8,
                      width: AppSizes.blockSizeHorizontal * 30,
                      padding: const EdgeInsets.only(left: 4, right: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(40.0),
                        border: Border.all(
                          color: Colors.white,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          match_percentage!,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColor.whiteColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSizes.blockSizeHorizontal * 2),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.only(
                        bottomLeft:
                        Radius.circular(AppSizes.blockSizeVertical * 2),
                        bottomRight:
                        Radius.circular(AppSizes.blockSizeVertical * 2),
                      ),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                              left: AppSizes.blockSizeVertical * 2,
                              top: AppSizes.blockSizeVertical * 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    Utils.truncateText(userName != null ? Utils.truncateText(userName!, 12) : 'Anonymous', 6),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: AppColor.whiteColor,
                                        fontSize: AppSizes.blockSizeHorizontal * 6),
                                  ),
                                  SizedBox(width: AppSizes.blockSizeHorizontal * 2),
                                  Text(
                                    age!,
                                    style: TextStyle(
                                        color: AppColor.whiteColor,
                                        fontSize: AppSizes.blockSizeHorizontal * 4),
                                  ),
                                  SizedBox(width: AppSizes.blockSizeHorizontal * 2),
                                  const SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: Icon(
                                      Icons.check_circle,
                                      size: 20,
                                      color: AppColor.whiteColor,
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.topRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 20),
                                  child: Icon(
                                    Icons.circle,
                                    color: Colors.cyan,
                                    size: AppSizes.blockSizeHorizontal * 4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: EdgeInsets.only(
                                left: AppSizes.blockSizeVertical * 2),
                            child: Text(
                              proffesion!,
                              style: TextStyle(
                                  color: AppColor.whiteColor,
                                  fontSize: AppSizes.blockSizeHorizontal * 4,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(
                                  AppSizes.blockSizeHorizontal * 3),
                              child: CustomButton(
                                label: state!,
                                onPressed: () {},
                                textColor: AppColor.whiteColor,
                                backgroundColor: Colors.grey,
                                borderRadius: 30,
                                width: AppSizes.blockSizeHorizontal * 30,
                                height: AppSizes.blockSizeHorizontal * 5,
                                fontSize: AppSizes.blockSizeHorizontal * 3,
                                fontWeight: FontWeight.w200,
                              ),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Text(
                                  religion!,
                                  style: TextStyle(
                                      color: AppColor.whiteColor,
                                      fontSize: AppSizes.blockSizeHorizontal * 4),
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
    ));
  }
}
