import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../../main.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import '../../controllers/userType_Controller.dart';

class ZegoService {
  Future<void> initZego() async {
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userType = prefs.getString("userType") ?? "Standard";
    String _userName = prefs.getString(PreferencesString.displayName) ?? "Unknown";
    String _userId = prefs.getString(PreferencesString.userId) ?? "Unknown";
    String profilePic = prefs.getString(PreferencesString.profilePic) ?? "Unknown";

    debugPrint("=============== [ZEGO SERVICE INIT LOG] ===============");
    debugPrint("Flutter Zego User ID  : '$_userId'");
    debugPrint("Flutter Zego User Name: '$_userName'");
    debugPrint("App ID                : ${AppStrings.zegoAppId}");
    debugPrint("========================================================");

    await ZegoUIKitPrebuiltCallInvitationService().init(
      appID: AppStrings.zegoAppId,
      appSign: AppStrings.zegoAppSign,
      userID: _userId,
      userName: _userName,
      config: ZegoCallInvitationConfig(
        canInvitingInCalling: true,
        endCallWhenInitiatorLeave: true,
        onlyInitiatorCanInvite: true,
        permissions: [],
      ),
      uiConfig: ZegoCallInvitationUIConfig(
        inviter: ZegoCallInvitationInviterUIConfig(
          backgroundBuilder: (
              BuildContext context,
              Size size,
              ZegoCallingBuilderInfo info,
              ) {
            return Container(
              width: size.width,
              height: size.height,
              decoration: const BoxDecoration(color: AppColor.secondaryColor),
            );
          },
          showAvatar: true,
          showCentralName: true,
          showCallingText: true,
          spacingBetweenAvatarAndName: 10.0,
          spacingBetweenNameAndCallingText: 20,
          cancelButton: ZegoCallButtonUIConfig(
            visible: true,
            icon: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.red,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 1.0),
              child: Center(
                child: SizedBox(
                  height: 25,
                  width: 25,
                  child: SvgPicture.asset(
                    'assets/images/icon_call.svg',
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            textStyle: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        invitee: ZegoCallInvitationInviteeUIConfig(
          backgroundBuilder: (
              BuildContext context,
              Size size,
              ZegoCallingBuilderInfo info,
              ) {
            return Container(
              width: size.width,
              height: size.height,
              decoration: const BoxDecoration(color: AppColor.secondaryColor),
            );
          },
          showAvatar: true,
          showCentralName: true,
          showCallingText: true,
          spacingBetweenAvatarAndName: 8.0,
          spacingBetweenNameAndCallingText: 4.0,
          declineButton: ZegoCallButtonUIConfig(
            visible: true,
            icon: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.red,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 1.0),
              child: Center(
                child: SizedBox(
                  height: 25,
                  width: 25,
                  child: SvgPicture.asset(
                    ImageAssets.iconCall,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            textStyle: const TextStyle(
              color: AppColor.secondaryColor,
              fontSize: 1,
            ),
          ),
          acceptButton: ZegoCallButtonUIConfig(
            visible: true,
            icon: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.green,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 1.0),
              child: Center(
                child: SizedBox(
                  height: 25,
                  width: 25,
                  child: SvgPicture.asset(
                    ImageAssets.iconCall,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            textStyle: const TextStyle(
              color: AppColor.secondaryColor,
              fontSize: 1,
            ),
          ),
        ),
      ),
      plugins: [ZegoUIKitSignalingPlugin()],
      requireConfig: (ZegoCallInvitationData data) {
        ZegoUIKitPrebuiltCallController()
            .hangUp(navigatorKey.currentState!.context).then((_){
              print("Call disconnected");
        });

        var config = (data.invitees.length > 1)
            ? ZegoCallType.videoCall == data.type
            ? ZegoUIKitPrebuiltCallConfig.groupVideoCall()
            : ZegoUIKitPrebuiltCallConfig.groupVoiceCall()
            : ZegoCallType.videoCall == data.type
            ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
            : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();

        config.duration.isVisible = true;
        config.duration.onDurationUpdate = (Duration duration) {
          int maxDurationInSeconds;
          if (userType == 'Exclusive') {
            maxDurationInSeconds = 3 * 60;
          } else if (userType == 'Premium') {
            maxDurationInSeconds = 2 * 60;
          } else {
            maxDurationInSeconds = 1 * 60;
          }

          if (duration.inSeconds >= maxDurationInSeconds) {
            ZegoUIKitPrebuiltCallController()
                .hangUp(navigatorKey.currentState!.context);
          }
        };


      /*  config.avatarBuilder = (BuildContext context, Size size,
            ZegoUIKitUser? user, Map extraInfo) {
          return user != null
              ? Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: NetworkImage(
                  profilePic,
                ),
              ),
            ),
          )
              : const SizedBox();
        };*/

        return config;
      },
    );
  }
}
