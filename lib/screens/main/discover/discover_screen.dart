import 'package:wedlock_application/theme/wedlock_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/routes/routes_name.dart';
import '../../../resources/widgets/custom_profile_card.dart';
import '../../../resources/widgets/profile_avatar.dart';
import '../../../resources/widgets/wedlock_app_bar.dart';
import '../../../resources/widgets/wedlock_empty_state.dart';
import '../../controllers/firebase_notification_controller.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../controllers/userType_Controller.dart';
import '../main_screen.dart';
import 'discover_filter_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  String? profilePic;
  late final MatchedProfileController profileController;

  @override
  void initState() {
    super.initState();
    profileController = Get.put(MatchedProfileController());
    loadProfilePic();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && profileController.connectedProfiles.isEmpty) {
        profileController.fetchAndCategorizeProfiles();
      }
    });
  }

  Future<void> loadProfilePic() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        profilePic = prefs.getString("profilePic") ?? "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final FirebaseNotificationController notificationController =
        Get.put(FirebaseNotificationController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(WedlockAppBar.kHeight),
          child: Obx(() {
            return WedlockAppBar(
              title: 'Connections',
              count: profileController.connectedProfiles.length,
              actions: [
                IconButton(
                  tooltip: 'Notifications',
                  constraints:
                      const BoxConstraints(minWidth: 44, minHeight: 44),
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Get.toNamed(RouteName.notificationScreen);
                    notificationController.clearNotificationCount();
                  },
                  icon: notificationController.notificationCount.value > 0
                      ? Badge.count(
                          count: notificationController.notificationCount.value,
                          backgroundColor: WedlockLight.badge,
                          textColor: Colors.white,
                          child: SvgPicture.asset(
                            ImageAssets.iconBell,
                            colorFilter: const ColorFilter.mode(
                              WedlockLight.text,
                              BlendMode.srcIn,
                            ),
                          ),
                        )
                      : SvgPicture.asset(
                          ImageAssets.iconBell,
                          colorFilter: const ColorFilter.mode(
                            WedlockLight.text,
                            BlendMode.srcIn,
                          ),
                        ),
                ),
                IconButton(
                  tooltip: 'Filters',
                  constraints:
                      const BoxConstraints(minWidth: 44, minHeight: 44),
                  padding: EdgeInsets.zero,
                  onPressed: () => showDiscoverFilterModal(context),
                  icon: SvgPicture.asset(
                    ImageAssets.iconDiscoverFilter,
                    colorFilter: const ColorFilter.mode(
                      WedlockLight.text,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
              avatar: Semantics(
                button: true,
                label: 'Open my profile',
                child: GestureDetector(
                  onTap: () => MainScreenState.openProfile(context),
                  child: ProfileAvatar(
                    imageUrl: profilePic ?? ImageAssets.placeHolderImage,
                    isOnline: true,
                  ),
                ),
              ),
            );
          }),
        ),
        body: RefreshIndicator(
          color: AppColor.secondaryColor,
          onRefresh: () async {
            await profileController.fetchAndCategorizeProfiles();
          },
          child: Obx(() {
            final String myType = userTypeController.userType.value;

            if (profileController.isLoading.value &&
                profileController.connectedProfiles.isEmpty) {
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

            if (profileController.connectedProfiles.isEmpty) {
              return noConnectionsYet(
                onFindPeople: () => MainScreenState.goToTab(context, 0),
                onRefresh: () => profileController.fetchAndCategorizeProfiles(),
                accent: myType == "Exclusive"
                    ? AppColor.primaryColor
                    : AppColor.secondaryColor,
              );
            }

            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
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
                      (BuildContext context, int index) {
                        final profile =
                            profileController.connectedProfiles[index];
                        final profileUserType = profile.userType ?? 'Standard';

                        double sigmaX;
                        double sigmaY;

                        if (myType == "Exclusive") {
                          sigmaX = 0;
                          sigmaY = 0;
                        } else if (myType == "Standard") {
                          sigmaX = 8;
                          sigmaY = 8;
                        } else if (myType == "Premium" &&
                            profileUserType == "Premium") {
                          sigmaX = 0;
                          sigmaY = 0;
                        } else if (myType == "Premium" &&
                            profileUserType == "Exclusive") {
                          sigmaX = 8;
                          sigmaY = 8;
                        } else if (myType == "Premium" &&
                            profileUserType == "Standard") {
                          sigmaX = 0;
                          sigmaY = 0;
                        } else {
                          sigmaX = 8;
                          sigmaY = 8;
                        }

                        return CustomCard(
                          sigmaX: sigmaX,
                          sigmaY: sigmaY,
                          onPressedProfile: () {
                            profileController.getUserDetailsById(
                              profile.userId ?? "",
                              profile.fcmToken ?? "",
                              profile.uid ?? "",
                            );
                          },
                          favColor: profileController
                                  .isFavorited(profile.userId ?? "")
                              ? AppColor.secondaryColor
                              : Colors.white,
                          color: (profile.userType == "Premium")
                              ? AppColor.secondaryColor
                              : (profile.userType == "Exclusive")
                                  ? AppColor.primaryColor
                                  : Colors.grey,
                          height: AppSizes.blockSizeHorizontal * 38.5,
                          padding: AppSizes.blockSizeHorizontal * 2,
                          userType: profile.userType ?? 'Standard',
                          onPressedStar: () {
                            profileController
                                .toggleFavorites(profile.userId!);
                          },
                          match_percentage:
                              "${profile.matchPercentage ?? 0}% match",
                          userName: profile.displayName,
                          proffesion: profile.occupation ?? 'Unknown',
                          state:
                              "${profile.state ?? ''}, ${profile.country ?? ''}",
                          age: (profile.gender != null && profile.age != null)
                              ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                              : (profile.age != null
                                  ? '${profile.age}'
                                  : 'N/A'),
                          religion: profile.religion ?? 'Unknown',
                          imageUrl: profile.profileImages != null &&
                                  profile.profileImages!.isNotEmpty
                              ? profile.profileImages!.first
                              : ImageAssets.placeHolderImage,
                        );
                      },
                      childCount: profileController.connectedProfiles.length,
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
