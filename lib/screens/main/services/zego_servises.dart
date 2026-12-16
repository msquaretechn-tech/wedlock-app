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
import '../../../utils/utils.dart';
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



Future<void> initZego() async {
  final UserTypeController userTypeController = Get.put(UserTypeController());
  userTypeController.loadUserType();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String userType = prefs.getString("userType") ?? "Standard";
  String _userName = prefs.getString(PreferencesString.displayName) ?? "Unknown";

  DateTime? callStartTime; // Variable to track call start time
  Timer? callTimer;

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }
  await ZegoUIKitPrebuiltCallInvitationService().init(
    appID: AppStrings.zegoAppId,
    appSign: AppStrings.zegoAppSign,
    userID: "jj",
    userName: "_userName",
    config: ZegoCallInvitationConfig(
      canInvitingInCalling: true,
      endCallWhenInitiatorLeave: true,
      onlyInitiatorCanInvite: true,
      permissions: [],
    ),
    invitationEvents: ZegoUIKitPrebuiltCallInvitationEvents(
      onIncomingCallAcceptButtonPressed: () {
        // Start tracking the call
        callStartTime = DateTime.now();
        callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
          // Optionally, update UI or log the ongoing duration here
        });

        Utils.snackBar("Call Received", "Call is received");
      },
      onIncomingCallDeclineButtonPressed: () {
        if (callStartTime != null) {
          final callDuration =
              DateTime.now().difference(callStartTime!).inSeconds;
          prefs.setInt("lastCallDuration", callDuration);
          callStartTime = null; // Reset start time
          callTimer?.cancel(); // Cancel timer
        }
        Utils.snackBar("Call Declined", "Call is declined");
      },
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
      // Configure based on invitees and call type
      var config = (data.invitees.length > 1)
          ? ZegoCallType.videoCall == data.type
          ? ZegoUIKitPrebuiltCallConfig.groupVideoCall()
          : ZegoUIKitPrebuiltCallConfig.groupVoiceCall()
          : ZegoCallType.videoCall == data.type
          ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
          : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();


      int totalCallDuration = 0; // Variable to keep track of the total call duration

      config.duration.isVisible = true;

      config.duration.onDurationUpdate = (Duration duration) async {
        // Fetch saved user settings or preferences
        SharedPreferences prefs = await SharedPreferences.getInstance();

        // Default max duration in seconds
        int maxDurationInSeconds;

        // Fetch or assign max duration based on user type or saved settings
        if (userType == 'Exclusive') {
          maxDurationInSeconds = prefs.getInt("exclusiveMaxDuration") ?? (3 * 60); // Use saved value or default
        } else if (userType == 'Premium') {
          maxDurationInSeconds = prefs.getInt("premiumMaxDuration") ?? (2 * 60); // Use saved value or default
        } else {
          maxDurationInSeconds = prefs.getInt("basicMaxDuration") ?? (1 * 60); // Use saved value or default
        }

        // Update the total call duration dynamically
        totalCallDuration = duration.inSeconds;

        // Check if the current call has reached the maximum duration
        if (duration.inSeconds >= maxDurationInSeconds) {
          ZegoUIKitPrebuiltCallController()
              .hangUp(navigatorKey.currentState!.context)
              .then((_) async {
            // Save the total call duration to SharedPreferences
            int previousCallDuration = prefs.getInt("totalCallDuration") ?? 0;
            int updatedDuration = previousCallDuration + totalCallDuration;

            await prefs.setInt("totalCallDuration", updatedDuration);

            // Reset totalCallDuration for the next call
            totalCallDuration = 0;

            Utils.snackBar(
              "Call Ended",
              "Total Call Duration: ${formatDuration(Duration(seconds: updatedDuration))}",
            );
          });
        }
      };



      return config;
    },
  );
}

