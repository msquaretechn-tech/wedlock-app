import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    double sectionHeight = AppSizes.screenHeight * 100;
    double sectionWidth = AppSizes.screenHeight * 100;

    return Container(
        height: AppSizes.blockSizeHorizontal * 115,
        width: sectionWidth,
        decoration: const BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            image: NetworkImage(
                "https://w0.peakpx.com/wallpaper/107/46/HD-wallpaper-best-pose-for-profile-for-men-profile-pose-men-best-glasses.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSizes.blockSizeVertical * 48.6),
            Container(
              height: AppSizes.blockSizeVertical * 9,
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppSizes.blockSizeVertical * 0),
                  bottomRight: Radius.circular(AppSizes.blockSizeVertical * 0),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        left: AppSizes.blockSizeVertical * 2,
                        top: AppSizes.blockSizeVertical * 1),
                    child: Row(
                      children: [
                        Text(
                          "Donalds",
                          style: TextStyle(
                              color: AppColor.whiteColor,
                              fontSize: AppSizes.blockSizeHorizontal * 5),
                        ),
                        SizedBox(width: AppSizes.blockSizeHorizontal * 2),
                        Text(
                          "44",
                          style: TextStyle(
                              color: AppColor.whiteColor,
                              fontSize: AppSizes.blockSizeHorizontal * 4),
                        ),
                        SizedBox(width: AppSizes.blockSizeHorizontal * 0.6),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsets.only(left: AppSizes.blockSizeVertical * 2),
                    child: Text(
                      "Digital creator",
                      style: TextStyle(
                          color: AppColor.whiteColor,
                          fontSize: AppSizes.blockSizeHorizontal * 3),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
