import 'package:wedlock_application/theme/wedlock_theme.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/routes/routes_name.dart';
import '../../../resources/widgets/custom_profile_card.dart';
import '../../../resources/widgets/one_profile_card.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../controllers/my_details_controller.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_chip.dart';
import '../../../resources/widgets/custom_profile_card_widget.dart';
import '../../../resources/widgets/profile_avatar.dart';
import '../main_screen.dart';
import '../../../resources/widgets/wedlock_app_bar.dart';
import '../../../resources/widgets/wedlock_empty_state.dart';
import '../discover/discover_filter_screen.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/chip_controller.dart';
import '../../controllers/firebase_notification_controller.dart';
import '../../controllers/userType_Controller.dart';

class MenuController extends GetxController {
  var selectedIndex = 0.obs;

  void setSelectedIndex(int index) {
    selectedIndex.value = index;
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MatchedProfileController _profileController =
      Get.put(MatchedProfileController());
  final MyDetailsController myDetailsController =
      Get.put(MyDetailsController());
  final AuthController authController = Get.put(AuthController());
  String? profilePic;
  String? profileType;


  @override
  void initState() {
    super.initState();
    loadProfilePic();
    loadUserType();
    // Defer: the controller sets Rx values synchronously (isLoading = true),
    // which would trigger Obx.setState while the tree is still building.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _profileController.fetchAndCategorizeProfiles();
    });
  }

  Future<void> loadUserType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    profileType = prefs.getString("userType") ?? "";
    print("userType is:$profileType");
  }

  Future<void> loadProfilePic() async {
    final myDetails = myDetailsController.myDetails.value;

    final profileImage = myDetails.data?.first.profileImage?.first;
    final displayName = myDetails.data?.first.basicLifestye?.displayName;

    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (profileImage != null && profileImage.isNotEmpty) {
      await prefs.setString(PreferencesString.profilePic, profileImage);
    }
    // Save the name even when there is no photo; never overwrite it with "".
    if (displayName != null && displayName.trim().isNotEmpty) {
      await prefs.setString(PreferencesString.displayName, displayName.trim());
    }

    setState(() {
      profilePic = prefs.getString(PreferencesString.profilePic) ?? "";
      profileType = prefs.getString("userType") ?? "";

      print("userType is:$profileType");

    });
  }

  @override
  Widget build(BuildContext context) {
    Get.put(AuthController());
    final FirebaseNotificationController notificationController =
        Get.put(FirebaseNotificationController());
    Get.put(MyDetailsController());
    final ChipController chipController = Get.put(ChipController());
    final MenuController menuController = Get.put(MenuController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();
    // Chip labels by content index (activeChipIndex picks the list below).
    // Index 0 was "All"; it is no longer shown (see _chipOrder).
    final List<String> filterList = [
      "All",
      "Matches",
      "Discover",
      "Connected",
      "Saved"
    ];

    return SafeArea(
      child: Scaffold(
        // backgroundColor: AppColor.whiteColor,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(WedlockAppBar.kHeight),
          child: Obx(() {
            return WedlockAppBar(
              title: 'Discover',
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
                PopupMenuButton<int>(
                  icon: SvgPicture.asset(
                    ImageAssets.iconFilter,
                    colorFilter: const ColorFilter.mode(
                      WedlockLight.text,
                      BlendMode.srcIn,
                    ),
                  ),
                  onSelected: (value) {
                    menuController.setSelectedIndex(value);
                  },
                  itemBuilder: (context) {
                    return [
                      PopupMenuItem(
                        value: 0,
                        child: Row(
                          children: [
                            Expanded(
                              child: Obx(() => Text(
                                    AppStrings.verticalScroll,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: menuController.selectedIndex.value ==
                                              0
                                          ? (userTypeController.userType ==
                                                  "Exclusive"
                                              ? AppColor.primaryColor
                                              : AppColor.secondaryColor)
                                          : Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  )),
                            ),
                            Image.asset(
                              ImageAssets.verticalScroolIcon,
                              height: 50,
                              width: 50,
                            ),
                          ],
                        ),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem(
                        value: 1,
                        child: Row(
                          children: [
                            Expanded(
                              child: Obx(() => Text(
                                    AppStrings.fourProfile,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: menuController.selectedIndex.value ==
                                              1
                                          ? (userTypeController.userType ==
                                                  "Exclusive"
                                              ? AppColor.primaryColor
                                              : AppColor.secondaryColor)
                                          : Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  )),
                            ),
                            Image.asset(
                              ImageAssets.verticalScroolIcon,
                              height: 50,
                              width: 50,
                            ),
                          ],
                        ),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem(
                        value: 2,
                        child: Row(
                          children: [
                            Expanded(
                              child: Obx(() => Text(
                                    AppStrings.oneProfile,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: menuController.selectedIndex.value ==
                                              2
                                          ? (userTypeController.userType ==
                                                  "Exclusive"
                                              ? AppColor.primaryColor
                                              : AppColor.secondaryColor)
                                          : Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  )),
                            ),
                            Image.asset(
                              ImageAssets.verticalScroolIcon,
                              height: 50,
                              width: 50,
                            ),
                          ],
                        ),
                      ),
                    ];
                  },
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
        body: Container(
          color: Colors.white,
          child: Obx(() {

            if (_profileController.isLoading.value) {
              return Center(
                child: CircularProgressIndicator(
                  color: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                ),
              );
            }

            String myType = userTypeController.userType.value;

            print("myType: $myType");
            print("myType: ${userTypeController.userType}");

            // Empty list for the active chip: keep the chips, show a message
            // in the plan colour (purple for Exclusive, blue otherwise).
            final int chip = chipController.activeChipIndex.value;
            final bool listIsEmpty = switch (chip) {
              2 => _profileController.discoverProfiles.isEmpty,
              3 => _profileController.connectedProfiles.isEmpty,
              4 => _profileController.favProfiles.isEmpty,
              _ => _profileController.allProfiles.isEmpty,
            };
            if (listIsEmpty) {
              return CustomScrollView(
                slivers: [
                  buildWidget(chipController, filterList),
                  SliverFillRemaining(
                    child: _emptyStateFor(
                      context,
                      chip,
                      chipController,
                      myType == "Exclusive"
                          ? AppColor.primaryColor
                          : AppColor.secondaryColor,
                    ),
                  ),
                ],
              );
            }

            if (menuController.selectedIndex.value == 0) {
              if (chipController.activeChipIndex.value == 0) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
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
                            // Get the profile from the controller
                            final profile =
                                _profileController.allProfiles[index];
                            final profileUserType = profile.userType!;

                            double sigmaX;
                            double sigmaY;

                            if (myType == "Exclusive"){
                              sigmaX = 0;
                              sigmaY = 0;
                            }else if(myType == "Standard"){
                              sigmaX = 8;
                              sigmaY = 8;
                            }else if(myType == "Premium" && profileUserType == "Premium"){
                              sigmaX = 0;
                              sigmaY = 0;
                            }else if(myType == "Premium" && profileUserType == "Exclusive"){
                              sigmaX = 8;
                              sigmaY = 8;
                            }else if(myType == "Premium" && profileUserType == "Standard"){
                              sigmaX = 0;
                              sigmaY = 0;
                            }else{
                              sigmaX = 8;
                              sigmaY = 8;
                            }

                            return CustomCard(

                              sigmaX: sigmaX,
                              sigmaY: sigmaY,

                              onPressedProfile: () {
                                _profileController.getUserDetailsById(
                                    profile.userId!,
                                    profile.fcmToken??"",
                                    profile.uid??""
                                );
                              },
                              favColor: _profileController
                                      .isFavorited(profile.userId!)
                                  ? AppColor.secondaryColor
                                  : Colors.white,
                              onPressedStar: () async {
                                await _profileController
                                    .toggleFavorites(profile.userId!);
                              },
                              userStatusColor: profile.userStatus == true
                                  ? Colors.cyan
                                  : Colors.grey,
                              color: (profile.userType == "Premium")
                                  ? AppColor.secondaryColor
                                  : (profile.userType == "Exclusive")
                                      ? AppColor.primaryColor
                                      : Colors.grey,
                              height: profile.userType == "Standard"
                                  ? AppSizes.blockSizeHorizontal * 38.5
                                  : AppSizes.blockSizeHorizontal * 38.5,
                              padding: profile.userType == "Standard"
                                  ? AppSizes.blockSizeHorizontal * 2
                                  : AppSizes.blockSizeHorizontal * 2,
                              userType: profile.userType ?? 'Standard',
                              match_percentage:
                                  "${profile.matchPercentage}% match",
                              userName: profile.displayName,
                              proffesion: profile.occupation ?? 'Unknown',
                              state: "${profile.state}, ${profile.country}",
                              age: (profile.gender != null &&
                                      profile.age != null)
                                  ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                  : 'N/A',
                              religion: profile.religion ?? 'Unknown',
                              imageUrl: profile.profileImages != null &&
                                      profile.profileImages!.isNotEmpty
                                  ? profile.profileImages!.first
                                  : ImageAssets.placeHolderImage,
                            );
                          },
                          childCount: _profileController.allProfiles.length,
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 1) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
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
                          final profile = _profileController.allProfiles[index];
                          final profileUserType = profile.userType!;

                          double sigmaX;
                          double sigmaY;

                          if (myType == "Exclusive"){
                            sigmaX = 0;
                            sigmaY = 0;
                          }else if(myType == "Standard"){
                            sigmaX = 8;
                            sigmaY = 8;
                          }else if(myType == "Premium" && profileUserType == "Premium"){
                            sigmaX = 0;
                            sigmaY = 0;
                          }else if(myType == "Premium" && profileUserType == "Exclusive"){
                            sigmaX = 8;
                            sigmaY = 8;
                          }else if(myType == "Premium" && profileUserType == "Standard"){
                            sigmaX = 0;
                            sigmaY = 0;
                          }else{
                            sigmaX = 8;
                            sigmaY = 8;
                          }

                          return CustomCard(
                            sigmaX: sigmaX,
                            sigmaY: sigmaY,
                            onPressedProfile: () {
                              _profileController.getUserDetailsById(
                                  profile.userId ?? "",
                                  profile.fcmToken ?? "",
                                  profile.uid ?? "");
                            },
                            favColor:
                                _profileController.isFavorited(profile.userId ?? "")
                                    ? AppColor.secondaryColor
                                    : Colors.white,
                            color: (profile.userType == "Premium")
                                ? AppColor.secondaryColor
                                : (profile.userType == "Exclusive")
                                    ? AppColor.primaryColor
                                    : Colors.grey,
                            height: profile.userType == "Standard"
                                ? AppSizes.blockSizeHorizontal * 38.5
                                : AppSizes.blockSizeHorizontal * 38.5,
                            padding: profile.userType == "Standard"
                                ? AppSizes.blockSizeHorizontal * 2
                                : AppSizes.blockSizeHorizontal * 2,
                            userType: profile.userType ?? 'Standard',
                            onPressedStar: () {
                              _profileController
                                  .toggleFavorites(profile.userId!);
                            },
                            match_percentage:
                                "${profile.matchPercentage}% match",
                            userName: profile.displayName,
                            proffesion: profile.occupation ?? 'Unknown',
                            state: "${profile.state}, ${profile.country}",
                            age: (profile.gender != null && profile.age != null)
                                ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                : 'N/A',
                            religion: profile.religion ?? 'Unknown',
                            imageUrl: profile.profileImages != null &&
                                    profile.profileImages!.isNotEmpty
                                ? profile.profileImages!.first
                                : ImageAssets.avatar,
                          );
                        },
                            childCount: _profileController.allProfiles.length),
                      ),
                    )
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 2) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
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
                          // Get the profile from the filtered list
                          final profile =
                              _profileController.discoverProfiles[index];

                          final profileUserType = profile.userType!;

                          double sigmaX;
                          double sigmaY;

                          if (myType == "Exclusive"){
                            sigmaX = 0;
                            sigmaY = 0;
                          }else if(myType == "Standard"){
                            sigmaX = 8;
                            sigmaY = 8;
                          }else if(myType == "Premium" && profileUserType == "Premium"){
                            sigmaX = 0;
                            sigmaY = 0;
                          }else if(myType == "Premium" && profileUserType == "Exclusive"){
                            sigmaX = 8;
                            sigmaY = 8;
                          }else if(myType == "Premium" && profileUserType == "Standard"){
                            sigmaX = 0;
                            sigmaY = 0;
                          }else{
                            sigmaX = 8;
                            sigmaY = 8;
                          }

                          return CustomCard(
                             sigmaX: sigmaX,
                             sigmaY: sigmaY,
                            onPressedProfile: () {
                              _profileController.getUserDetailsById(
                                  profile.userId ?? "",
                                  profile.fcmToken ?? "",
                                  profile.uid ?? "");
                            },
                            favColor:
                                _profileController.isFavorited(profile.userId ?? "")
                                    ? AppColor.secondaryColor
                                    : Colors.white,
                            color: (profile.userType == "Premium")
                                ? AppColor.secondaryColor
                                : (profile.userType == "Exclusive")
                                    ? AppColor.primaryColor
                                    : Colors.grey,
                            height: profile.userType == "Standard"
                                ? AppSizes.blockSizeHorizontal * 38.5
                                : AppSizes.blockSizeHorizontal * 38.5,
                            padding: profile.userType == "Standard"
                                ? AppSizes.blockSizeHorizontal * 2
                                : AppSizes.blockSizeHorizontal * 2,
                            userType: profile.userType ?? 'Standard',
                            onPressedStar: () {
                              _profileController
                                  .toggleFavorites(profile.userId!);
                            },
                            match_percentage:
                                "${profile.matchPercentage}% match",
                            userName: profile.displayName,
                            proffesion: profile.occupation ?? 'Unknown',
                            state: "${profile.state}, ${profile.country}",
                            age: (profile.gender != null && profile.age != null)
                                ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                : 'N/A',
                            religion: profile.religion ?? 'Unknown',
                            imageUrl: profile.profileImages != null &&
                                    profile.profileImages!.isNotEmpty
                                ? profile.profileImages!.first
                                : ImageAssets.avatar,
                          );
                        },
                            childCount:
                                _profileController.discoverProfiles.length),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 3) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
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
                                _profileController.connectedProfiles[index];
                            final profileUserType = profile.userType!;

                            double sigmaX;
                            double sigmaY;

                            if (myType == "Exclusive"){
                              sigmaX = 0;
                              sigmaY = 0;
                            }else if(myType == "Standard"){
                              sigmaX = 8;
                              sigmaY = 8;
                            }else if(myType == "Premium" && profileUserType == "Premium"){
                              sigmaX = 0;
                              sigmaY = 0;
                            }else if(myType == "Premium" && profileUserType == "Exclusive"){
                              sigmaX = 8;
                              sigmaY = 8;
                            }else if(myType == "Premium" && profileUserType == "Standard"){
                              sigmaX = 0;
                              sigmaY = 0;
                            }else{
                              sigmaX = 8;
                              sigmaY = 8;
                            }

                            return CustomCard(
                               sigmaX: sigmaX,
                               sigmaY: sigmaY,
                              onPressedProfile: () {
                                _profileController.getUserDetailsById(
                                    profile.userId ?? "",
                                    profile.fcmToken ?? "",
                                    profile.uid ?? "");
                              },
                              favColor: _profileController
                                      .isFavorited(profile.userId ?? "")
                                  ? AppColor.secondaryColor
                                  : Colors.white,
                              color: (profile.userType == "Premium")
                                  ? AppColor.secondaryColor
                                  : (profile.userType == "Exclusive")
                                      ? AppColor.primaryColor
                                      : Colors.grey,
                              height: profile.userType == "Standard"
                                  ? AppSizes.blockSizeHorizontal * 38.5
                                  : AppSizes.blockSizeHorizontal * 38.5,
                              padding: profile.userType == "Standard"
                                  ? AppSizes.blockSizeHorizontal * 2
                                  : AppSizes.blockSizeHorizontal * 2,
                              userType: profile.userType ?? 'Standard',
                              onPressedStar: () {
                                _profileController
                                    .toggleFavorites(profile.userId!);
                              },
                              match_percentage:
                                  "${profile.matchPercentage}% match",
                              userName: profile.displayName,
                              proffesion: profile.occupation ?? 'Unknown',
                              state: "${profile.state}, ${profile.country}",
                              age: (profile.gender != null &&
                                      profile.age != null)
                                  ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                  : 'N/A',
                              religion: profile.religion ?? 'Unknown',
                              imageUrl: profile.profileImages != null &&
                                      profile.profileImages!.isNotEmpty
                                  ? profile.profileImages!.first
                                  : ImageAssets.avatar,
                            );
                          },
                          childCount:
                              _profileController.connectedProfiles.length,
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 4) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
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
                            if (index >=
                                _profileController.favProfiles.length) {
                              return const SizedBox
                                  .shrink(); // Return an empty widget
                            }

                            final profile =
                                _profileController.favProfiles[index];
                            final profileUserType = profile.userType!;

                            double sigmaX;
                            double sigmaY;

                            if (myType == "Exclusive"){
                              sigmaX = 0;
                              sigmaY = 0;
                            }else if(myType == "Standard"){
                              sigmaX = 8;
                              sigmaY = 8;
                            }else if(myType == "Premium" && profileUserType == "Premium"){
                              sigmaX = 0;
                              sigmaY = 0;
                            }else if(myType == "Premium" && profileUserType == "Exclusive"){
                              sigmaX = 8;
                              sigmaY = 8;
                            }else if(myType == "Premium" && profileUserType == "Standard"){
                              sigmaX = 0;
                              sigmaY = 0;
                            }else{
                              sigmaX = 8;
                              sigmaY = 8;
                            }

                            return CustomCard(
                               sigmaX: sigmaX,
                               sigmaY: sigmaY,
                              onPressedProfile: () {
                                _profileController.getUserDetailsById(
                                    profile.userId!,
                                    profile.fcmToken!,
                                    profile.uid!);
                              },
                              color: (profile.userType == "Premium")
                                  ? AppColor.secondaryColor
                                  : (profile.userType == "Exclusive")
                                      ? AppColor.primaryColor
                                      : Colors.grey,
                              height: profile.userType == "Standard"
                                  ? AppSizes.blockSizeHorizontal * 28.5
                                  : AppSizes.blockSizeHorizontal * 38.5,
                              padding: profile.userType == "Standard"
                                  ? AppSizes.blockSizeHorizontal * 2
                                  : AppSizes.blockSizeHorizontal * 2,
                              userType: profile.userType ?? 'Standard',
                              onPressedStar: () {
                                _profileController
                                    .toggleFavorites(profile.userId!);
                              },
                              match_percentage:
                                  "${profile.matchPercentage}% match",
                              userName: profile.displayName,
                              proffesion: profile.occupation ?? 'Unknown',
                              state: "${profile.state}, ${profile.country}",
                              age: (profile.gender != null &&
                                      profile.age != null)
                                  ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                  : 'N/A',
                              religion: profile.religion ?? 'Unknown',
                              imageUrl: profile.profileImages != null &&
                                      profile.profileImages!.isNotEmpty
                                  ? profile.profileImages!.first
                                  : ImageAssets.avatar,
                            );
                          },
                          childCount: _profileController.favProfiles
                              .length, // Ensure this reflects the correct length
                        ),
                      ),
                    ),
                  ],
                );
              }
            }

            else if (menuController.selectedIndex.value == 1) {
              if (chipController.activeChipIndex.value == 0) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 0, vertical: 0),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical *
                              95, // Adjust the height as needed
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                (_profileController.allProfiles.length / 4).ceil(),
                            itemBuilder: (context, blockIndex) {
                              return Container(
                                margin: const EdgeInsets.all(5.0),
                                width: MediaQuery.sizeOf(context).width,
                                child: GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10, // Space between rows
                                    crossAxisSpacing: 10.0,
                                    childAspectRatio: 0.60,
                                  ),
                                  itemCount: (blockIndex * 4 + 4 <=
                                          _profileController.allProfiles.length)
                                      ? 4
                                      : _profileController.allProfiles.length % 4,
                                  itemBuilder: (context, index) {
                                    // Calculate the correct data index
                                    final dataIndex = blockIndex * 4 + index;

                                    // Fetch the correct profile for the current grid item
                                    final profile =
                                        _profileController.allProfiles[dataIndex];
                                    final profileUserType = profile.userType!;

                                    double sigmaX;
                                    double sigmaY;

                                    if (myType == "Exclusive"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Standard"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Premium"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Standard"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else{
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }


                                    return CustomCard2X2(
                                      sigmaX: sigmaX,
                                      sigmaY: sigmaY,
                                      onPressedProfile: () {
                                        _profileController.getUserDetailsById(
                                            profile.userId ?? "",
                                            profile.fcmToken ?? "",
                                            profile.uid ?? "");
                                      },
                                      favColor: _profileController
                                          .isFavorited(profile.userId ?? "")
                                          ? AppColor.secondaryColor
                                          : Colors.white,
                                      onPressedStar: () async {
                                        await _profileController
                                            .toggleFavorites(profile.userId!);
                                      },
                                      color: (profile.userType == "Premium")
                                          ? AppColor.secondaryColor
                                          : (profile.userType == "Exclusive")
                                              ? AppColor.primaryColor
                                              : Colors.grey,
                                      height: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 43.4
                                          : AppSizes.blockSizeHorizontal * 43.4,
                                      padding: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 2
                                          : AppSizes.blockSizeHorizontal * 2,
                                      userType: profile.userType ?? 'Standard',
                                      match_percentage:
                                          "${profile.matchPercentage}% match",
                                      userName: profile.displayName,
                                      proffesion:
                                          profile.occupation ?? 'Unknown',
                                      state:
                                          "${profile.state}, ${profile.country}",
                                      age: (profile.gender != null &&
                                              profile.age != null)
                                          ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                          : 'N/A',
                                      religion: profile.religion ?? 'Unknown',
                                      imageUrl: profile.profileImages != null &&
                                              profile.profileImages!.isNotEmpty
                                          ? profile.profileImages!.first
                                          : ImageAssets.avatar,
                                    );
                                  },
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 1) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 0, vertical: 0),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical *
                              95, // Adjust the height as needed
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                (_profileController.profiles.length / 4).ceil(),
                            itemBuilder: (context, blockIndex) {
                              return Container(
                                margin: const EdgeInsets.all(5.0),
                                width: MediaQuery.sizeOf(context).width,
                                child: GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10, // Space between rows
                                    crossAxisSpacing: 10.0,
                                    childAspectRatio: 0.60,
                                  ),
                                  itemCount: (blockIndex * 4 + 4 <=
                                          _profileController.allProfiles.length)
                                      ? 4
                                      : _profileController.allProfiles.length % 4,
                                  itemBuilder: (context, index) {
                                    // Calculate the correct data index
                                    final dataIndex = blockIndex * 4 + index;

                                    final profile =
                                        _profileController.allProfiles[dataIndex];

                                    final profileUserType = profile.userType!;

                                    double sigmaX;
                                    double sigmaY;

                                    if (myType == "Exclusive"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Standard"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Premium"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Standard"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else{
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }

                                    return CustomCard2X2(
                                      sigmaY: sigmaY,
                                      sigmaX: sigmaX,
                                      onPressedProfile: () {
                                        _profileController.getUserDetailsById(
                                            profile.userId ?? "",
                                            profile.fcmToken ?? "",
                                            profile.uid ?? "");
                                      },
                                      favColor: _profileController
                                          .isFavorited(profile.userId ?? "")
                                          ? AppColor.secondaryColor
                                          : Colors.white,
                                      onPressedStar: () async {
                                        await _profileController
                                            .toggleFavorites(profile.userId!);
                                      },
                                      color: (profile.userType == "Premium")
                                          ? AppColor.secondaryColor
                                          : (profile.userType == "Exclusive")
                                              ? AppColor.primaryColor
                                              : Colors.grey,
                                      height: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 43.4
                                          : AppSizes.blockSizeHorizontal * 43.4,
                                      padding: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 2
                                          : AppSizes.blockSizeHorizontal * 2,
                                      userType: profile.userType ?? 'Standard',
                                      match_percentage:
                                          "${profile.matchPercentage}% match",
                                      userName: profile.displayName,
                                      proffesion:
                                          profile.occupation ?? 'Unknown',
                                      state:
                                          "${profile.state}, ${profile.country}",
                                      age: (profile.gender != null &&
                                              profile.age != null)
                                          ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                          : 'N/A',
                                      religion: profile.religion ?? 'Unknown',
                                      imageUrl: profile.profileImages != null &&
                                              profile.profileImages!.isNotEmpty
                                          ? profile.profileImages!.first
                                          : ImageAssets.avatar,
                                    );
                                  },
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 2) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 0, vertical: 0),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical *
                              95, // Adjust the height as needed
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                (_profileController.discoverProfiles.length / 4).ceil(),
                            itemBuilder: (context, blockIndex) {
                              return Container(
                                margin: const EdgeInsets.all(5.0),
                                width: MediaQuery.sizeOf(context).width,
                                child: GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10, // Space between rows
                                    crossAxisSpacing: 10.0,
                                    childAspectRatio: 0.60,
                                  ),
                                  itemCount: (blockIndex * 4 + 4 <=
                                          _profileController.discoverProfiles.length)
                                      ? 4
                                      : _profileController.discoverProfiles.length % 4,
                                  itemBuilder: (context, index) {
                                    // Calculate the correct data index
                                    final dataIndex = blockIndex * 4 + index;

                                    final profile =
                                        _profileController.discoverProfiles[dataIndex];
                                    final profileUserType = profile.userType!;

                                    double sigmaX;
                                    double sigmaY;

                                    if (myType == "Exclusive"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Standard"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Premium"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Standard"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else{
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }

                                    return CustomCard2X2(
                                      sigmaY: sigmaY,
                                      sigmaX: sigmaX,
                                      onPressedProfile: () {
                                        _profileController.getUserDetailsById(
                                            profile.userId!,
                                            profile.fcmToken!,
                                            profile.uid!);
                                      },
                                      onPressedStar: () {},
                                      color: (profile.userType == "Premium")
                                          ? AppColor.secondaryColor
                                          : (profile.userType == "Exclusive")
                                              ? AppColor.primaryColor
                                              : Colors.grey,
                                      height: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 43.4
                                          : AppSizes.blockSizeHorizontal * 43.4,
                                      padding: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 2
                                          : AppSizes.blockSizeHorizontal * 2,
                                      userType: profile.userType ?? 'Standard',
                                      match_percentage:
                                          "${profile.matchPercentage}% match",
                                      userName: profile.displayName,
                                      proffesion:
                                          profile.occupation ?? 'Unknown',
                                      state:
                                          "${profile.state}, ${profile.country}",
                                      age: (profile.gender != null &&
                                              profile.age != null)
                                          ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                          : 'N/A',
                                      religion: profile.religion ?? 'Unknown',
                                      imageUrl: profile.profileImages != null &&
                                              profile.profileImages!.isNotEmpty
                                          ? profile.profileImages!.first
                                          : ImageAssets.avatar,
                                    );
                                  },
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 3) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 0, vertical: 0),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical *
                              95, // Adjust the height as needed
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                (_profileController.connectedProfiles.length / 4).ceil(),
                            itemBuilder: (context, blockIndex) {
                              return Container(
                                margin: const EdgeInsets.all(5.0),
                                width: MediaQuery.sizeOf(context).width,
                                child: GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10, // Space between rows
                                    crossAxisSpacing: 10.0,
                                    childAspectRatio: 0.60,
                                  ),
                                  itemCount: (blockIndex * 4 + 4 <=
                                          _profileController.connectedProfiles.length)
                                      ? 4
                                      : _profileController.connectedProfiles.length % 4,
                                  itemBuilder: (context, index) {
                                    // Calculate the correct data index
                                    final dataIndex = blockIndex * 4 + index;

                                    // Fetch the correct profile for the current grid item
                                    final profile =
                                        _profileController.connectedProfiles[dataIndex];
                                    final profileUserType = profile.userType!;

                                    double sigmaX;
                                    double sigmaY;

                                    if (myType == "Exclusive"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Standard"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Premium"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Standard"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else{
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }

                                    return CustomCard2X2(
                                      sigmaY: sigmaY,
                                      sigmaX: sigmaX,
                                      onPressedProfile: () {
                                        _profileController.getUserDetailsById(
                                            profile.userId ?? "",
                                            profile.fcmToken ?? "",
                                            profile.uid ?? "");
                                      },
                                      favColor: _profileController
                                          .isFavorited(profile.userId ?? "")
                                          ? AppColor.secondaryColor
                                          : Colors.white,
                                      onPressedStar: () async {
                                        await _profileController
                                            .toggleFavorites(profile.userId!);
                                      },
                                      color: (profile.userType == "Premium")
                                          ? AppColor.secondaryColor
                                          : (profile.userType == "Exclusive")
                                              ? AppColor.primaryColor
                                              : Colors.grey,
                                      height: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 43.4
                                          : AppSizes.blockSizeHorizontal * 43.4,
                                      padding: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 2
                                          : AppSizes.blockSizeHorizontal * 2,
                                      userType: profile.userType ?? 'Standard',
                                      match_percentage:
                                          "${profile.matchPercentage}% match",
                                      userName: profile.displayName,
                                      proffesion:
                                          profile.occupation ?? 'Unknown',
                                      state:
                                          "${profile.state}, ${profile.country}",
                                      age: (profile.gender != null &&
                                              profile.age != null)
                                          ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                          : 'N/A',
                                      religion: profile.religion ?? 'Unknown',
                                      imageUrl: profile.profileImages != null &&
                                              profile.profileImages!.isNotEmpty
                                          ? profile.profileImages!.first
                                          : ImageAssets.avatar,
                                    );
                                  },
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 4) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 0, vertical: 0),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical *
                              95, // Adjust the height as needed
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                (_profileController.favProfiles.length / 4).ceil(),
                            itemBuilder: (context, blockIndex) {
                              return Container(
                                margin: const EdgeInsets.all(5.0),
                                width: MediaQuery.sizeOf(context).width,
                                child: GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10, // Space between rows
                                    crossAxisSpacing: 10.0,
                                    childAspectRatio: 0.60,
                                  ),
                                  itemCount: (blockIndex * 4 + 4 <=
                                          _profileController.favProfiles.length)
                                      ? 4
                                      : _profileController.favProfiles.length % 4,
                                  itemBuilder: (context, index) {
                                    // Calculate the correct data index
                                    final dataIndex = blockIndex * 4 + index;

                                    // Fetch the correct profile for the current grid item
                                    final profile =
                                        _profileController.favProfiles[dataIndex];
                                    final profileUserType = profile.userType!;

                                    double sigmaX;
                                    double sigmaY;

                                    if (myType == "Exclusive"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Standard"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Premium"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }else if(myType == "Premium" && profileUserType == "Standard"){
                                      sigmaX = 0;
                                      sigmaY = 0;
                                    }else{
                                      sigmaX = 8;
                                      sigmaY = 8;
                                    }

                                    return CustomCard2X2(
                                      sigmaY: sigmaY,
                                      sigmaX: sigmaX,
                                      onPressedProfile: () {
                                        _profileController.getUserDetailsById(
                                            profile.userId ?? "",
                                            profile.fcmToken ?? "",
                                            profile.uid ?? "");
                                      },
                                      favColor: _profileController
                                          .isFavorited(profile.userId ?? "")
                                          ? AppColor.secondaryColor
                                          : Colors.white,
                                      onPressedStar: () async {
                                        await _profileController
                                            .toggleFavorites(profile.userId!);
                                      },
                                      color: (profile.userType == "Premium")
                                          ? AppColor.secondaryColor
                                          : (profile.userType == "Exclusive")
                                              ? AppColor.primaryColor
                                              : Colors.grey,
                                      height: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 43.4
                                          : AppSizes.blockSizeHorizontal * 43.4,
                                      padding: profile.userType == "Standard"
                                          ? AppSizes.blockSizeHorizontal * 2
                                          : AppSizes.blockSizeHorizontal * 2,
                                      userType: profile.userType ?? 'Standard',
                                      match_percentage:
                                          "${profile.matchPercentage}% match",
                                      userName: profile.displayName,
                                      proffesion:
                                          profile.occupation ?? 'Unknown',
                                      state:
                                          "${profile.state}, ${profile.country}",
                                      age: (profile.gender != null &&
                                              profile.age != null)
                                          ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                          : 'N/A',
                                      religion: profile.religion ?? 'Unknown',
                                      imageUrl: profile.profileImages != null &&
                                              profile.profileImages!.isNotEmpty
                                          ? profile.profileImages!.first
                                          : ImageAssets.avatar,
                                    );
                                  },
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              // Add more cases if needed for other indices
            }

            else if (menuController.selectedIndex.value == 2) {
              if (chipController.activeChipIndex.value == 0) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 10),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical * 65,
                          child: PageView.builder(
                            controller: PageController(),
                            itemCount: _profileController.allProfiles.length +
                                (_profileController.isLoadingMore.value
                                    ? 1
                                    : 0),
                            onPageChanged: (index) {
                              if (index ==
                                  _profileController.allProfiles.length - 1) {
                                // _profileController.loadMoreProfiles();
                              }
                            },
                            itemBuilder: (context, index) {
                              if (index == _profileController.allProfiles.length) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }

                              final profile =
                                  _profileController.allProfiles[index];

                              final profileUserType = profile.userType!;

                              double sigmaX;
                              double sigmaY;

                              if (myType == "Exclusive"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Standard"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Premium"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Standard"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else{
                                sigmaX = 8;
                                sigmaY = 8;
                              }

                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4.0),
                                child: OneProfileCardForIOS(
                                  sigmaX: sigmaX,
                                  sigmaY: sigmaY,
                                  onPressedProfile: () {
                                    _profileController.getUserDetailsById(
                                        profile.userId ?? "",
                                        profile.fcmToken ?? "",
                                        profile.uid ?? "");
                                  },
                                  favColor: _profileController
                                      .isFavorited(profile.userId ?? "")
                                      ? AppColor.secondaryColor
                                      : Colors.white,
                                  onPressedStar: () async {
                                    await _profileController
                                        .toggleFavorites(profile.userId!);
                                  },
                                  color: (profile.userType == "Premium")
                                      ? AppColor.secondaryColor
                                      : (profile.userType == "Exclusive")
                                          ? AppColor.primaryColor
                                          : Colors.grey,
                                  height: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 72
                                      : AppSizes.blockSizeHorizontal * 72,
                                  padding: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 4
                                      : AppSizes.blockSizeHorizontal * 4,
                                  userType: profile.userType ?? 'Standard',
                                  match_percentage:
                                      "${profile.matchPercentage}% match",
                                  userName: profile.displayName,
                                  proffesion: profile.occupation ?? 'Unknown',
                                  state: "${profile.state}, ${profile.country}",
                                  age: (profile.gender != null &&
                                          profile.age != null)
                                      ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                      : 'N/A',
                                  religion: profile.religion ?? 'Unknown',
                                  imageUrl: profile.profileImages != null &&
                                          profile.profileImages!.isNotEmpty
                                      ? profile.profileImages!.first
                                      : ImageAssets.avatar,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 1) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 10),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical * 65,
                          child: PageView.builder(
                            controller: PageController(),
                            itemCount: _profileController.allProfiles.length +
                                (_profileController.isLoadingMore.value
                                    ? 1
                                    : 0),
                            onPageChanged: (index) {
                              if (index ==
                                  _profileController.allProfiles.length - 1) {
                                // _profileController.loadMoreProfiles();
                              }
                            },
                            itemBuilder: (context, index) {
                              if (index == _profileController.allProfiles.length) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }

                              final profile =
                                  _profileController.allProfiles[index];
                              final profileUserType = profile.userType!;

                              double sigmaX;
                              double sigmaY;

                              if (myType == "Exclusive"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Standard"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Premium"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Standard"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else{
                                sigmaX = 8;
                                sigmaY = 8;
                              }


                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4.0),
                                child: OneProfileCardForIOS(
                                  sigmaX: sigmaX,
                                  sigmaY: sigmaY,
                                  onPressedProfile: () {
                                    _profileController.getUserDetailsById(
                                        profile.userId ?? "",
                                        profile.fcmToken ?? "",
                                        profile.uid ?? "");
                                  },
                                  favColor: _profileController
                                      .isFavorited(profile.userId ?? "")
                                      ? AppColor.secondaryColor
                                      : Colors.white,
                                  onPressedStar: () async {
                                    await _profileController
                                        .toggleFavorites(profile.userId!);
                                  },
                                  color: (profile.userType == "Premium")
                                      ? AppColor.secondaryColor
                                      : (profile.userType == "Exclusive")
                                          ? AppColor.primaryColor
                                          : Colors.grey,
                                  height: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 72
                                      : AppSizes.blockSizeHorizontal * 72,
                                  padding: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 4
                                      : AppSizes.blockSizeHorizontal * 4,
                                  userType: profile.userType ?? 'Standard',
                                  match_percentage:
                                      "${profile.matchPercentage}% match",
                                  userName: profile.displayName,
                                  proffesion: profile.occupation ?? 'Unknown',
                                  state: "${profile.state}, ${profile.country}",
                                  age: (profile.gender != null &&
                                          profile.age != null)
                                      ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                      : 'N/A',
                                  religion: profile.religion ?? 'Unknown',
                                  imageUrl: profile.profileImages != null &&
                                          profile.profileImages!.isNotEmpty
                                      ? profile.profileImages!.first
                                      : ImageAssets.avatar,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 2) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 10),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical * 65,
                          child: PageView.builder(
                            controller: PageController(),
                            itemCount: _profileController.discoverProfiles.length +
                                (_profileController.isLoadingMore.value
                                    ? 1
                                    : 0),
                            onPageChanged: (index) {
                              if (index ==
                                  _profileController.discoverProfiles.length - 1) {
                                // _profileController.loadMoreProfiles();
                              }
                            },
                            itemBuilder: (context, index) {
                              if (index == _profileController.discoverProfiles.length) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }

                              final profile =
                                  _profileController.discoverProfiles[index];
                              final profileUserType = profile.userType!;

                              double sigmaX;
                              double sigmaY;

                              if (myType == "Exclusive"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Standard"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Premium"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Standard"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else{
                                sigmaX = 8;
                                sigmaY = 8;
                              }

                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4.0),
                                child: OneProfileCardForIOS(
                                  sigmaX: sigmaX,
                                  sigmaY: sigmaY,
                                  onPressedProfile: () {
                                    _profileController.getUserDetailsById(
                                        profile.userId!,
                                        profile.fcmToken!,
                                        profile.uid!);
                                  },
                                  onPressedStar: () {},
                                  color: (profile.userType == "Premium")
                                      ? AppColor.secondaryColor
                                      : (profile.userType == "Exclusive")
                                          ? AppColor.primaryColor
                                          : Colors.grey,
                                  height: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 72
                                      : AppSizes.blockSizeHorizontal * 72,
                                  padding: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 4
                                      : AppSizes.blockSizeHorizontal * 4,
                                  userType: profile.userType ?? 'Standard',
                                  match_percentage:
                                      "${profile.matchPercentage}% match",
                                  userName: profile.displayName,
                                  proffesion: profile.occupation ?? 'Unknown',
                                  state: "${profile.state}, ${profile.country}",
                                  age: (profile.gender != null &&
                                          profile.age != null)
                                      ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                      : 'N/A',
                                  religion: profile.religion ?? 'Unknown',
                                  imageUrl: profile.profileImages != null &&
                                          profile.profileImages!.isNotEmpty
                                      ? profile.profileImages!.first
                                      : ImageAssets.avatar,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 3) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 10),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical * 65,
                          child: PageView.builder(
                            controller: PageController(),
                            itemCount: _profileController.connectedProfiles.length +
                                (_profileController.isLoadingMore.value
                                    ? 1
                                    : 0),
                            onPageChanged: (index) {
                              if (index ==
                                  _profileController.connectedProfiles.length - 1) {
                                // _profileController.loadMoreProfiles();
                              }
                            },
                            itemBuilder: (context, index) {
                              if (index == _profileController.connectedProfiles.length) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }

                              final profile =
                                  _profileController.connectedProfiles[index];
                              final profileUserType = profile.userType!;

                              double sigmaX;
                              double sigmaY;

                              if (myType == "Exclusive"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Standard"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Premium"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Standard"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else{
                                sigmaX = 8;
                                sigmaY = 8;
                              }


                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4.0),
                                child: OneProfileCardForIOS(
                                   sigmaX: sigmaX,
                                   sigmaY: sigmaY,

                                onPressedProfile: () {
                                    _profileController.getUserDetailsById(
                                        profile.userId ?? "",
                                        profile.fcmToken ?? "",
                                        profile.uid ?? "");
                                  },
                                  favColor: _profileController
                                      .isFavorited(profile.userId ?? "")
                                      ? AppColor.secondaryColor
                                      : Colors.white,
                                  onPressedStar: () async {
                                    await _profileController
                                        .toggleFavorites(profile.userId!);
                                  },
                                  color: (profile.userType == "Premium")
                                      ? AppColor.secondaryColor
                                      : (profile.userType == "Exclusive")
                                          ? AppColor.primaryColor
                                          : Colors.grey,
                                  height: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 72
                                      : AppSizes.blockSizeHorizontal * 72,
                                  padding: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 4
                                      : AppSizes.blockSizeHorizontal * 4,
                                  userType: profile.userType ?? 'Standard',
                                  match_percentage:
                                      "${profile.matchPercentage}% match",
                                  userName: profile.displayName,
                                  proffesion: profile.occupation ?? 'Unknown',
                                  state: "${profile.state}, ${profile.country}",
                                  age: (profile.gender != null &&
                                          profile.age != null)
                                      ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                      : 'N/A',
                                  religion: profile.religion ?? 'Unknown',
                                  imageUrl: profile.profileImages != null &&
                                          profile.profileImages!.isNotEmpty
                                      ? profile.profileImages!.first
                                      : ImageAssets.avatar,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              else if (chipController.activeChipIndex.value == 4) {
                return CustomScrollView(
                  slivers: [
                    buildWidget(chipController, filterList),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 10),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          height: AppSizes.blockSizeVertical * 65,
                          child: PageView.builder(
                            controller: PageController(),
                            itemCount: _profileController.favProfiles.length +
                                (_profileController.isLoadingMore.value
                                    ? 1
                                    : 0),
                            onPageChanged: (index) {
                              if (index ==
                                  _profileController.favProfiles.length - 1) {
                                // _profileController.loadMoreProfiles();
                              }
                            },
                            itemBuilder: (context, index) {
                              if (index == _profileController.favProfiles.length) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }

                              final profile =
                                  _profileController.favProfiles[index];
                              final profileUserType = profile.userType!;

                              double sigmaX;
                              double sigmaY;

                              if (myType == "Exclusive"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Standard"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Premium"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else if(myType == "Premium" && profileUserType == "Exclusive"){
                                sigmaX = 8;
                                sigmaY = 8;
                              }else if(myType == "Premium" && profileUserType == "Standard"){
                                sigmaX = 0;
                                sigmaY = 0;
                              }else{
                                sigmaX = 8;
                                sigmaY = 8;
                              }

                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4.0),
                                child: OneProfileCardForIOS(
                              sigmaX: sigmaX,
                              sigmaY: sigmaY,
                                  onPressedProfile: () {
                                    _profileController.getUserDetailsById(
                                        profile.userId!,
                                        profile.fcmToken!,
                                        profile.uid!);
                                  },
                                  onPressedStar: () {
                                    _profileController.toggleFavorites(profile.userId!);
                                  },
                                  color: (profile.userType == "Premium")
                                      ? AppColor.secondaryColor
                                      : (profile.userType == "Exclusive")
                                          ? AppColor.primaryColor
                                          : Colors.grey,
                                  height: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 72
                                      : AppSizes.blockSizeHorizontal * 72,
                                  padding: profile.userType == "Standard"
                                      ? AppSizes.blockSizeHorizontal * 4
                                      : AppSizes.blockSizeHorizontal * 4,
                                  userType: profile.userType ?? 'Standard',
                                  match_percentage:
                                      "${profile.matchPercentage}% match",
                                  userName: profile.displayName,
                                  proffesion: profile.occupation ?? 'Unknown',
                                  state: "${profile.state}, ${profile.country}",
                                  age: (profile.gender != null &&
                                          profile.age != null)
                                      ? '${profile.gender == AppStrings.man ? 'M' : profile.gender == AppStrings.woman ? 'F' : 'N'} ${profile.age}'
                                      : 'N/A',
                                  religion: profile.religion ?? 'Unknown',
                                  imageUrl: profile.profileImages != null &&
                                          profile.profileImages!.isNotEmpty
                                      ? profile.profileImages!.first
                                      : ImageAssets.avatar,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
            }

            return CustomScrollView(
              slivers: [
                buildWidget(chipController, filterList),
                SliverFillRemaining(
                  child: noMatchesYet(
                    onBrowse: () => chipController.setActiveChip(2),
                    accent: myType == "Exclusive"
                        ? AppColor.primaryColor
                        : AppColor.secondaryColor,
                  ),
                ),
              ],
            );

          }),
        ),
      ),
    );
  }

  /// Chips shown, left to right, as content indices into filterList:
  /// Discover, Matches, Connected, Saved. "All" (0) is hidden.
  static const List<int> _chipOrder = [2, 1, 3, 4];

  /// The empty message for each chip. "Browse" buttons go to Discover (2).
  Widget _emptyStateFor(BuildContext context, int chip,
      ChipController chipController, Color accent) {
    void browse() => chipController.setActiveChip(2);
    switch (chip) {
      case 1:
        return noMatchesYet(onBrowse: browse, accent: accent);
      case 3:
        return noConnectionsYet(onFindPeople: browse, accent: accent);
      case 4:
        return noFavouritesYet(onBrowse: browse, accent: accent);
      default:
        return noProfilesMatchFilters(
          onAdjustFilters: () => showDiscoverFilterModal(context),
          accent: accent,
        );
    }
  }

  Widget buildWidget(ChipController chipController , filterList ){

    return SliverMainAxisGroup(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(
              horizontal: 10.0, vertical: 10),
          sliver: SliverToBoxAdapter(
            child: SizedBox(
              height: 45.0,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _chipOrder.length,
                itemBuilder: (context, position) {
                  final int index = _chipOrder[position];
                  return Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Obx(
                          () => CustomChip(
                        label: filterList[index],
                        isActive:
                        chipController.activeChipIndex.value ==
                            index,
                        onTap: () {
                          chipController.setActiveChip(index);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(
              'Exclusive members appear first.',
              style: TextStyle(
                fontSize: 13,
                color: WedlockLight.textMuted,
              ),
            ),
          ),
        ),
      ],
    );
  }

}

class CustomDropdown extends StatelessWidget {
  final List<String> items;
  final List<IconData> icons;
  final String avatarUrl;
  final bool isOnline;
  final ValueChanged<String> onChanged;
  final String? selectedValue;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.icons,
    required this.avatarUrl,
    required this.onChanged,
    this.selectedValue,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2(
        customButton: Padding(
          padding: const EdgeInsets.only(right: 10.0),
          child: ProfileAvatar(
            imageUrl: avatarUrl,
            isOnline: isOnline,
          ),
        ),
        items: items
            .asMap()
            .map((index, item) => MapEntry(
                  index,
                  DropdownMenuItem<String>(
                    value: item,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Icon(
                          icons[index],
                          size: 16,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ))
            .values
            .toList(),
        onChanged: (value) {
          onChanged(value as String);
        },
        buttonStyleData: ButtonStyleData(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        dropdownStyleData: DropdownStyleData(
          width: 160,
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.redAccent,
          ),
          offset: const Offset(40, -4),
        ),
        menuItemStyleData: MenuItemStyleData(
          customHeights: List<double>.filled(items.length, 48),
          padding: const EdgeInsets.only(left: 16, right: 16),
        ),
      ),
    );
  }
}
