import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../main/profile/personal_background_section.dart';
import '../../main/profile/religious_section.dart';
import '../../main/profile/slider/slider_section.dart';
import '../../../app/app_size_config.dart';
import 'about_section.dart';
import 'education_details_section.dart';
import 'family_details_section.dart';
import 'location_background_section.dart';
import 'my_interest_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    String fcmToken = Get.parameters[AppStrings.fcmToken] ?? '';
    String uid = Get.parameters['uid'] ?? '';
    String callId = Get.parameters['userId'] ?? '';

    String connectionUserId = Get.parameters['connectionUserId'] ?? '';

    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            body: Container(
              color: WedlockPalette.gray50,
              child: ListView(
                children: [
                  SizedBox(
                      height: AppSizes.blockSizeVertical * 65,
                      child:  SliderSection(fcmToken: fcmToken , uid:uid ,callID:callId)),
                  AboutSection(fcmToken: fcmToken , uid:uid , connectionUserId: connectionUserId),
                  const MyInterestSection(),

                  const FamilyDetailsSection(),
                  const SizedBox(
                    height: 10,
                  ),
                  const ReligiousSection(),
                  const SizedBox(
                    height: 10,
                  ),
                  const LocationBackgroundSection(),
                  const SizedBox(
                    height: 10,
                  ),
                  const PersonalBackgroundSection(),
                  const SizedBox(
                    height: 10,
                  ),
                  const EducationDetailsSection(),
                  const SizedBox(
                    height: 30,
                  ),
                ],
              ),
            )));
  }
}
