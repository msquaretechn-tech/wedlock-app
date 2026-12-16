import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/widgets/custom_profile_card.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../controllers/userType_Controller.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  late final MatchedProfileController profileController;

  @override
  void initState() {
    super.initState();
    profileController = Get.put(MatchedProfileController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && profileController.favProfiles.isEmpty) {
        profileController.fetchAndCategorizeProfiles();
      }
    });
  }

  double _blur(String myType, String profileUserType) {
    if (myType == "Exclusive") return 0;
    if (myType == "Premium") {
      return profileUserType == "Exclusive" ? 8 : 0;
    }
    return 8;
  }

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: false,
          backgroundColor: AppColor.whiteColor,
          elevation: 0,
          titleSpacing: 16,
          title: Obx(() => Text.rich(
                TextSpan(
                  text: "Saved",
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    color: AppColor.blackColor,
                  ),
                  children: [
                    TextSpan(
                      text: " (${profileController.favProfiles.length})",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
                maxLines: 1,
              )),
        ),
        body: RefreshIndicator(
          color: AppColor.secondaryColor,
          onRefresh: () => profileController.fetchAndCategorizeProfiles(),
          child: Obx(() {
            final String myType = userTypeController.userType.value;
            final favs = profileController.favProfiles;

            if (profileController.isLoading.value && favs.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.6,
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: AppColor.secondaryColor,
                      ),
                    ),
                  ),
                ],
              );
            }

            if (favs.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.6,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.favorite_border,
                                size: 68, color: Colors.grey.shade400),
                            const SizedBox(height: 16),
                            const Text(
                              "Nothing saved yet",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: WedlockPalette.slate800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Profiles you star will be saved here.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  // Bottom padding keeps the last row clear of the floating nav bar.
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 110),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10.0,
                      crossAxisSpacing: 10.0,
                      childAspectRatio: 0.60,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final profile = favs[index];
                        final profileUserType = profile.userType ?? 'Standard';
                        final sigma = _blur(myType, profileUserType);

                        return CustomCard(
                          sigmaX: sigma,
                          sigmaY: sigma,
                          onPressedProfile: () {
                            profileController.getUserDetailsById(
                              profile.userId ?? "",
                              profile.fcmToken ?? "",
                              profile.uid ?? "",
                            );
                          },
                          favColor:
                              profileController.isFavorited(profile.userId ?? "")
                                  ? AppColor.secondaryColor
                                  : Colors.white,
                          color: (profile.userType == "Premium")
                              ? AppColor.secondaryColor
                              : (profile.userType == "Exclusive")
                                  ? AppColor.primaryColor
                                  : Colors.grey,
                          height: AppSizes.blockSizeHorizontal * 38.5,
                          padding: AppSizes.blockSizeHorizontal * 2,
                          userType: profileUserType,
                          onPressedStar: () {
                            profileController.toggleFavorites(profile.userId!);
                          },
                          match_percentage:
                              "${profile.matchPercentage ?? 0}% match",
                          userName: profile.displayName,
                          proffesion: profile.occupation ?? 'Unknown',
                          state:
                              "${profile.state ?? ''}, ${profile.country ?? ''}",
                          age: (profile.gender != null && profile.age != null)
                              ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                              : (profile.age != null ? '${profile.age}' : 'N/A'),
                          religion: profile.religion ?? 'Unknown',
                          imageUrl: profile.profileImages != null &&
                                  profile.profileImages!.isNotEmpty
                              ? profile.profileImages!.first
                              : ImageAssets.placeHolderImage,
                        );
                      },
                      childCount: favs.length,
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
