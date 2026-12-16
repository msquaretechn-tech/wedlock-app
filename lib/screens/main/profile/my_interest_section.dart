import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/style/style.dart';
import '../../../resources/widgets/custom_profile_chip.dart';
import '../../controllers/matched_profile_controller.dart';

class MyInterestSection extends StatelessWidget {
  const MyInterestSection({super.key});

  List<List<String>> getRandomGroupedInterests(List<String> interests) {
    List<List<String>> groupedInterests = [];
    Random random = Random();
    int index = 0;

    while (index < interests.length) {
      int groupSize = random.nextInt(3) + 2;
      groupSize = min(groupSize, interests.length - index);
      groupedInterests.add(interests.sublist(index, index + groupSize));
      index += groupSize;
    }

    return groupedInterests;
  }

  @override
  Widget build(BuildContext context) {
    final MatchedProfileController profileController =
        Get.put(MatchedProfileController());
    AppSizes().init(context);

    return Obx(() {
      if (profileController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      if (profileController.errorMessage.isNotEmpty) {
        return Center(child: Text(profileController.errorMessage.value));
      }

      final userDetails = profileController.userDetails.value;
      final interestAndHobbies =
          userDetails.data?.first.interestAndHobbies ?? [];

      final groupedInterests = getRandomGroupedInterests(interestAndHobbies);

      return Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.all(AppSizes.blockSizeHorizontal * 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    'assets/images/icon_thumb.svg',
                    color: Colors.black,
                  ),
                  SizedBox(width: AppSizes.blockSizeHorizontal * 2),
                  Text(
                    "My Interest",
                    style: getSemiBoldStyle(color: Colors.black),
                  ),
                ],
              ),
              SizedBox(height: AppSizes.blockSizeHorizontal * 2),
              const Text(
                "",
                style: TextStyle(color: Colors.black54),
              ),
              Column(
                children: List.generate(groupedInterests.length, (rowIndex) {
                  final rowItems = groupedInterests[rowIndex];
                  return Padding(
                    padding:
                        EdgeInsets.only(bottom: AppSizes.blockSizeVertical * 2),
                    child: Row(
                      children: List.generate(rowItems.length, (chipIndex) {
                        final hobby = rowItems[chipIndex];
                        return Padding(
                          padding: EdgeInsets.only(
                              right: AppSizes.blockSizeHorizontal * 2),
                          child: CustomProfileChip(
                            height: 30,
                            label: hobby,
                            onTap: () {
                              // Handle tap
                            },
                            backgroundColor: Colors.white,
                            borderColor: Colors.grey,
                            borderRadius: 30,
                            labelColor: Colors.black,
                            fontSize: 12,
                          ),
                        );
                      }),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      );
    });
  }
}
