import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';

void showIncomingCallModal(BuildContext context) {
  AppSizes().init(context);

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

  showDialog(
    context: context,
    builder: (context) {
      return PopScope(
        onPopInvoked: (bool) async {
          SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
              overlays: SystemUiOverlay.values);
        },
        child: AlertDialog(
          insetPadding: const EdgeInsets.all(0),
          backgroundColor: AppColor.secondaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
          content: SizedBox(
            width: AppSizes.screenWidth,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                        onTap: () async {
                          SystemChrome.setEnabledSystemUIMode(
                              SystemUiMode.manual,
                              overlays: SystemUiOverlay.values);
                          Navigator.pop(context);
                        },
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        )),
                    Padding(
                      padding: EdgeInsets.only(
                          left: AppSizes.blockSizeHorizontal * 25),
                      child: const Text(
                        "Incoming Call",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: AppSizes.blockSizeVertical * 25,
                ),
                const Center(
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage('assets/images/avatar.jpg'),
                  ),
                ),
                SizedBox(
                  height: AppSizes.blockSizeVertical * 2,
                ),
                const Center(
                  child: Text(
                    "User Name Here",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                    ),
                  ),
                ),
                SizedBox(
                  height: AppSizes.blockSizeVertical * 1,
                ),
                const Center(
                  child: Text(
                    "+91 6677889977",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                  ),
                ),
                SizedBox(
                  height: AppSizes.blockSizeVertical * 5,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.red),
                      margin: const EdgeInsets.symmetric(horizontal: 1.0),
                      child: Center(
                        child: Container(
                          height: 25,
                          width: 25,
                          child: SvgPicture.asset(
                            'assets/images/icon_call.svg',
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.green),
                      margin: const EdgeInsets.symmetric(horizontal: 1.0),
                      child: Center(
                        child: Container(
                          height: 25,
                          width: 25,
                          child: SvgPicture.asset(
                            'assets/images/icon_call.svg',
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  ).then((_) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: SystemUiOverlay.values);
  });
}
