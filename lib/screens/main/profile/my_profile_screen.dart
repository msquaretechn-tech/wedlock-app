import 'package:wedlock_application/theme/wedlock_theme.dart';
import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/routes/routes_name.dart';
import 'package:url_launcher/url_launcher.dart';
import 'widgets/phone_row.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/style/style.dart';
import '../../../resources/widgets/custom_toggle_button.dart';
import '../../../resources/widgets/wedlock_app_bar.dart';
import '../../../resources/widgets/wedlock_error_state.dart';
import '../../controllers/userType_Controller.dart';
import '../../main/profile/modals/basic_lifestyle_modal_form.dart';
import '../../main/profile/modals/education_modal_form.dart';
import '../../main/profile/modals/family_details_modal_form.dart';
import 'widgets/my_interests_card.dart';
import 'widgets/profile_detail_row.dart';
import 'widgets/partner_preferences_card.dart';
import 'widgets/religious_privacy_boxes.dart';
import '../../main/profile/modals/location_background_modal_form.dart';
import '../../main/profile/modals/personal_background_modal_form.dart';
import '../../main/profile/modals/upload_photo_modal.dart';
import '../../../utils/utils.dart';
import '../../../utils/time_format.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/fonts/app_fonts.dart';
import '../../../resources/widgets/circular_percentage_indicator.dart';
import '../../../resources/widgets/custom_profile_chip.dart';
import '../../../app/app_size_config.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/my_details_controller.dart';
import 'modals/religious_modal_form.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  Widget _settingsMenu() {
    // Medium weight (w500): readable without looking heavy.
    const textStyle = TextStyle(
        fontSize: 14, fontWeight: FontWeight.w500, color: WedlockLight.text);
    final ButtonStyle rowStyle = ButtonStyle(
      minimumSize: WidgetStateProperty.all(const Size(0, 38)),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: const VisualDensity(horizontal: 0, vertical: -2),
      padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 12, vertical: 4)),
      textStyle: WidgetStateProperty.all(textStyle),
    );
    // Opened in the system browser: the site's server doesn't send its full
    // certificate chain, which Android's in-app WebView rejects (blank page).
    // Switch back to InAppWebViewScreen once the server is fixed.
    Future<void> web(String title, String path) async {
      final ok = await launchUrl(
        Uri.parse('https://wedlock.com.au/$path'),
        mode: LaunchMode.externalApplication,
      );
      if (!ok) Utils.snackBar('Message', 'Could not open $title');
    }

    Widget item(String label,
        {Widget? trailing, required VoidCallback onTap}) {
      return MenuItemButton(
        // Tighter rows: default is 48px tall with generous side padding.
        style: rowStyle,
        onPressed: onTap,
        trailingIcon: trailing,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 190),
          child: Text(label, style: textStyle),
        ),
      );
    }

    Widget header(String label) => Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 16, 4),
          child: Obx(() {
            final UserTypeController userTypeController =
                Get.find<UserTypeController>();
            final Color headerColor =
                userTypeController.userType.value == "Exclusive"
                    ? AppColor.primaryColor
                    : AppColor.secondaryColor;
            return Text(label,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: headerColor));
          }),
        );

    return MenuAnchor(
      builder: (context, controller, _) => IconButton(
        tooltip: "Settings",
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
        icon: const Icon(Icons.settings_outlined, color: Colors.black),
      ),
      menuChildren: [
        header("Account"),
        item("Notifications",
            trailing: const Icon(Icons.notifications_none, size: 20),
            onTap: () => Get.toNamed(RouteName.notificationScreen)),
        item("Change password",
            onTap: () => Get.toNamed(RouteName.changePasswordScreen,
                arguments: {'signedIn': true})),
        const Divider(height: 8, thickness: 0.5),
        header("Safety and support"),
        item("Safety", onTap: () => web("Safety", "safety")),
        item("Community Guidelines",
            onTap: () => web("Community Guidelines", "community-guidelines")),
        item("Help",
            trailing: const Icon(Icons.help_outline, size: 20),
            onTap: () => web("Help", "help")),
        const Divider(height: 8, thickness: 0.5),
        header("Legal and company"),
        item("Privacy Policy",
            onTap: () => web("Privacy Policy", "privacy-policy")),
        item("Terms and Conditions",
            onTap: () => web("Terms and Conditions", "terms-conditions")),
        item("About Us", onTap: () => web("About Us", "about-us")),
        const Divider(height: 8, thickness: 0.5),
        item("Log out", onTap: () {
          Get.put(AuthController()).logout();
        }),
        MenuItemButton(
          onPressed: () {
            final ctx = Get.context;
            if (ctx == null) return;
            showDialog(
              context: ctx,
              builder: (dialogContext) => AlertDialog(
                title: const Text("Delete Account"),
                content: const Text(
                  "Are you sure you want to permanently delete your account? This action cannot be undone.",
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(dialogContext).pop(),
                    child: const Text("Cancel"),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                      Get.put(AuthController()).deleteMyAccount(ctx);
                    },
                    child: const Text(
                      "Delete Account",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            );
          },
          style: rowStyle,
          child: const Text(
            "Delete Account",
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: WedlockLight.badge),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final MyDetailsController myDetailsController =
        Get.put(MyDetailsController());
    final PageController _controller = PageController();
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();

    Color editIconColor = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;

    return Scaffold(
        backgroundColor: Colors.white,
        appBar: WedlockAppBar(
          title: 'Profile',
          actions: [_settingsMenu()],
        ),
        body: Obx(() {
          if (myDetailsController.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          final myDetails = myDetailsController.myDetails.value;
          final firstData =
              (myDetails.data != null && myDetails.data!.isNotEmpty)
                  ? myDetails.data!.first
                  : null;

          if (myDetailsController.errorMessage.isNotEmpty || firstData == null) {
            return WedlockErrorState(
              what: 'your profile',
              isOffline: false,
              onRetry: () => myDetailsController.fetchMyDetails(),
            );
          }

          final profileImage = firstData.profileImage;

          final fullName =
              '${Utils.capitalize(firstData.basicLifestye?.firstName ?? '')} ${Utils.capitalize(firstData.basicLifestye?.lastName ?? '')}';
          final gender = firstData.basicLifestye?.gender ?? "";
    
          return SafeArea(
            child: Container(
              color: WedlockPalette.gray50,
              child: ListView(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 16.0, top: 16, right: 16, bottom: 8),
                        child: Container(
                                decoration: BoxDecoration(
                                  color: WedlockPalette.brand20,
                                  borderRadius: BorderRadius.circular(
                                      10),
                                ),
                                child: ListTile(
                                  leading:  CircularPercentageIndicator(
                                      percentage: double.tryParse(myDetailsController.totalProfileCompletion.value) ?? 0.0,),
                                    title: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 8.0, left: 8),
                                        child: Text(
                                          "Complete your profile",
                                          style: getBoldStyle16(
                                              color: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 8.0 , left: 8),
                                        child: Text(
                                          "Complete at least 50% of your profile to unlock messaging.",
                                          style: getMediumStyle(
                                              color: Colors.black45),
                                        ),
                                      )
                                    ],
                                  ),
                                )),
                          ),
                        ],
                      ),
                  SizedBox(
                    height: AppSizes.blockSizeVertical * 60,
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
                          child: PageView.builder(
                            controller: _controller,
                            itemCount: profileImage?.length,
                            itemBuilder: (context, index) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(10), // Adjust the radius as needed
                                child: Image.network(
                                  profileImage![index],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              );
                            },
                          ),
                        ),
                        Positioned(
                          top: AppSizes.blockSizeVertical * 3,
                          left: 0,
                          right: 0,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Center(
                              child: SmoothPageIndicator(
                                controller: _controller,
                                count: profileImage!.length,
                                effect: const WormEffect(
                                  dotWidth: 50,
                                  dotHeight: 5,
                                  dotColor: Colors.white30,
                                  activeDotColor: AppColor.whiteColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 20,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: AppSizes.blockSizeVertical * 5,
                                          top: AppSizes.blockSizeVertical * 1),
                                      child: Row(
                                        children: [
                                          Text(
                                            myDetails.data?.first.basicLifestye?.displayName ?? '',
                                            style: const TextStyle(
                                                color: AppColor.whiteColor,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20),
                                          ),
                                          SizedBox(width: AppSizes.blockSizeHorizontal * 2),
                                          Text(
                                              myDetails.data?.first.basicLifestye?.age ?? '',
                                            style: const TextStyle(
                                                color: AppColor.whiteColor,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14),
                                          ),
                                          SizedBox(
                                              width: AppSizes.blockSizeHorizontal * 0.6),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: AppSizes.blockSizeVertical * 5),
                                      child: Text(
                                        myDetails.data?.first.educationAndFinancial?.occupation ?? "Not specified",
                                        style: const TextStyle(
                                            color: AppColor.whiteColor,
                                            fontSize: 15),
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: GestureDetector(
                                    onTap: (){
                                      //uploadPhotoModal(context);
                                    },
                                    child: Container(
                                      height: 50,
                                      width: 50,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(50),
                                          color: Colors.white),
                                      margin: const EdgeInsets.symmetric(horizontal: 1.0),
                                      child: IconButton(
                                          icon:SvgPicture.asset(
                                            ImageAssets.editIconBlack,
                                          ),
                                          onPressed: () {
                                            uploadPhotoModal(context);
                                          }
                                      ),
                                    ),
                
                                  ),
                
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                
                  const SizedBox(height: 10,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: ExpansionTile(
                          initiallyExpanded: true,
                          shape: const Border(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.basicAndLifestyle,
                                style: getMediumStyle(
                                  color: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                      onTap: () {
                                        basicLifestyleBackgroundModal(
                                            context);
                                      },
                                      child: SvgPicture.asset(
                                        ImageAssets.editIcon,
                                        colorFilter: ColorFilter.mode(
                                          editIconColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  CustomToggleButton(),
                                ],
                              )
                            ],
                          ),
                          children: [
                            const Divider(
                              thickness: 1,
                            ),
                
                
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Text(
                                      Utils.truncateText(fullName, 16),
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        color: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Row(
                                    children: [
                                      CustomProfileChip(
                                        height: 30,
                                        width: 70,
                                        label: myDetails.data?.first.basicLifestye?.gender ??"",
                                        onTap: () {
                                        },
                                        backgroundColor: WedlockPalette.cream,
                                        borderColor: WedlockPalette.cream,
                                        borderRadius: 30,
                                        labelColor: Colors.black,
                                        fontSize: 13,
                                      ),
                                      const SizedBox(width: 5,),
                                      CustomProfileChip(
                                        height: 30,
                                        label: myDetails.data?.first.basicLifestye?.age ??"",
                                        onTap: () {
                                        },
                                        backgroundColor: WedlockPalette.cream,
                                        borderColor: WedlockPalette.cream,
                                        borderRadius: 30,
                                        labelColor: Colors.black,
                                        fontSize: 13,
                                      ),
                                    ],
                                  ),
                                )
                
                              ],
                            ),
                
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: () =>
                                    basicLifestyleBackgroundModal(context),
                                child: Container(
                                  width: AppSizes.screenWidth,
                                  decoration: BoxDecoration(
                                    color: WedlockPalette.brand20, // White color
                                    borderRadius: BorderRadius.circular(
                                        10), // Rounded corners
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 8.0, left: 8, right: 8),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "About ${Utils.capitalize(myDetails.data?.first.basicLifestye?.firstName ?? '')}",
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                    fontSize: 18,
                                                    color: Colors.black),
                                              ),
                                              Icon(
                                                Icons.edit_outlined,
                                                size: 18,
                                                color: editIconColor,
                                              ),
                                            ],
                                          ),
                                        ),
                                         Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text( myDetails.data?.first.basicLifestye?.about ?? '',style: const TextStyle(
                                            color: WedlockPalette.gray600,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500
                                          ),),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            ProfileDetailRow(label: AppStrings.religion, value: myDetails.data?.first.religiousBackground?.religion, accent: editIconColor, tone: 0),
                            ProfileDetailRow(label: AppStrings.maritalStatus, value: myDetails.data?.first.basicLifestye?.maritalStatus, accent: editIconColor, tone: 1),
                            ProfileDetailRow(label: AppStrings.postedBy, value: myDetails.data?.first.basicLifestye?.postedBy, accent: editIconColor, tone: 2),
                            ProfileDetailRow(label: AppStrings.noOfChildren, value: myDetails.data?.first.basicLifestye?.numberOfChildren?.toString(), accent: editIconColor, tone: 3),
                            const PhoneRow(),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: ExpansionTile(
                          initiallyExpanded: true,
                          shape: const Border(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.familyDetails,
                                style: getMediumStyle(
                                  color: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                      onTap: () {
                                        showFamilyDetailsModal(context);
                                      },
                                      child: SvgPicture.asset(
                                        ImageAssets.editIcon,
                                        colorFilter: ColorFilter.mode(
                                          editIconColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  CustomToggleButton(),
                                ],
                              )
                            ],
                          ),
                          children: [
                            const Divider(
                              thickness: 1,
                            ),
                            ProfileDetailRow(label: AppStrings.fatherOccupation, value: myDetails.data?.first.familyDetails?.fatherOccupation, accent: editIconColor, tone: 0),
                            ProfileDetailRow(label: AppStrings.motherOccupation, value: myDetails.data?.first.familyDetails?.motherOccupation, accent: editIconColor, tone: 1),
                            ProfileDetailRow(label: AppStrings.nosOfSiblings, value: myDetails.data?.first.familyDetails?.numberOfSiblings, accent: editIconColor, tone: 2),
                            ProfileDetailRow(label: AppStrings.livingWithFamily, value: myDetails.data?.first.familyDetails?.livingWithFamily, accent: editIconColor, tone: 3),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: ExpansionTile(
                          initiallyExpanded: true,
                          shape: const Border(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.personalBackground,
                                style: getMediumStyle(
                                  color: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                      onTap: () {
                                        personalBackgroundModal(context);
                                      },
                                      child:SvgPicture.asset(
                                        ImageAssets.editIcon,
                                        colorFilter: ColorFilter.mode(
                                          editIconColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  CustomToggleButton(),
                                ],
                              )
                            ],
                          ),
                          children: [
                            const Divider(
                              thickness: 1,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 16, right: 16, top: 8),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Text(AppStrings.height,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                              fontFamily: FontConstants
                                                  .fontFamilyProxima,
                                              color: Color.fromARGB(255, 71, 100, 120))),
                                    ],
                                  ),
                                  const SizedBox(width: 50),
                                  CustomProfileChip(
                                    height: 30,
                                    label: myDetails.data?.first.personalBackground?.height ??"Not specified",
                                    onTap: () {
                                      // Handle tap
                                    },
                                    backgroundColor: WedlockPalette.blue25,
                                    borderColor: WedlockPalette.blue25,
                                    borderRadius: 30,
                                    labelColor: AppColor.primaryColor,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 16, right: 16, top: 16),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Text(AppStrings.weight,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                              fontFamily: FontConstants
                                                  .fontFamilyProxima,
                                              color: Color.fromARGB(255, 71, 100, 120))),
                                    ],
                                  ),
                                  const SizedBox(width: 50),
                                  CustomProfileChip(
                                    height: 30,
                                    label: myDetails.data?.first.personalBackground?.weight ??"Not specified",
                                    onTap: () {
                                      // Handle tap
                                    },
                                    backgroundColor: WedlockPalette.blue25,
                                    borderColor: WedlockPalette.blue25,
                                    borderRadius: 30,
                                    labelColor: AppColor.primaryColor,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 16, right: 16, top: 16),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Text(AppStrings.bodyType,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                              fontFamily: FontConstants
                                                  .fontFamilyProxima,
                                              color: Color.fromARGB(255, 71, 100, 120))),
                                    ],
                                  ),
                                  const SizedBox(width: 50),
                                  CustomProfileChip(
                                    height: 30,
                                    label: myDetails.data?.first.personalBackground?.bodyType ??"Not specified",
                                    onTap: () {
                                      // Handle tap
                                    },
                                    backgroundColor: WedlockPalette.blue25,
                                    borderColor: WedlockPalette.blue25,
                                    borderRadius: 30,
                                    labelColor: AppColor.primaryColor,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 16, right: 16, top: 16),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Text(AppStrings.language,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                              fontFamily: FontConstants
                                                  .fontFamilyProxima,
                                              color: Color.fromARGB(255, 71, 100, 120))),
                                    ],
                                  ),
                                  CustomProfileChip(
                                    height: 30,
                                    label: myDetails.data?.first.personalBackground?.language ??"Not specified",
                                    onTap: () {
                                      // Handle tap
                                    },
                                    backgroundColor: WedlockPalette.pink50,
                                    borderColor: WedlockPalette.pink50,
                                    borderRadius: 30,
                                    labelColor: WedlockPalette.pink500,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 16, right: 16, top: 16),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Text(AppStrings.smokingHabbits,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                              fontFamily: FontConstants
                                                  .fontFamilyProxima,
                                              color: Color.fromARGB(255, 71, 100, 120))),
                                    ],
                                  ),
                                  CustomProfileChip(
                                    height: 30,
                                    onTap: () {
                                      // Handle tap
                                    },
                                    label: myDetails.data?.first.personalBackground?.smokingHabbit ??"Not specified",
                                    backgroundColor: WedlockPalette.green50,
                                    borderColor: WedlockPalette.green50,
                                    borderRadius: 30,
                                    labelColor: WedlockPalette.green600,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 16, right: 16, top: 16),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Text(AppStrings.drinkingHabbits,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                              fontFamily: FontConstants
                                                  .fontFamilyProxima,
                                              color: Color.fromARGB(255, 71, 100, 120))),
                                    ],
                                  ),
                                  CustomProfileChip(
                                    height: 30,
                                    label: myDetails.data?.first.personalBackground?.drinkingHabbit ??"Not specified",
                                    onTap: () {
                                      // Handle tap
                                    },
                                    backgroundColor: WedlockPalette.chipIdle,
                                    borderColor: WedlockPalette.chipIdle,
                                    borderRadius: 30,
                                    labelColor: WedlockPalette.navy900,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 16, right: 16, top: 8),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Text("Diet",
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                              fontFamily: FontConstants
                                                  .fontFamilyProxima,
                                              color: Color.fromARGB(255, 71, 100, 120))),
                                    ],
                                  ),
                                  const SizedBox(width: 50),
                                  CustomProfileChip(
                                    height: 30,
                                    label: myDetails.data?.first.personalBackground?.diet ??"Not specified",
                                    onTap: () {
                                      // Handle tap
                                    },
                                    backgroundColor: WedlockPalette.chipIdle,
                                    borderColor: WedlockPalette.chipIdle,
                                    borderRadius: 30,
                                    labelColor: WedlockPalette.navy900,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ],
                  ),
                
                  const SizedBox(
                    height: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: ExpansionTile(
                          initiallyExpanded: true,
                          shape: const Border(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.religiousBackground,
                                style: getMediumStyle(
                                  color: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                      onTap: () {
                                        showReligiousModal(context);
                                      },
                                      child: SvgPicture.asset(
                                        ImageAssets.editIcon,
                                        colorFilter: ColorFilter.mode(
                                          editIconColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  CustomToggleButton(),
                                ],
                              )
                            ],
                          ),
                          children: [
                            const Divider(
                              thickness: 1,
                            ),
                            for (final (i, (label, value)) in [
                              (AppStrings.religion, myDetails.data?.first.religiousBackground?.religion),
                              (AppStrings.subCommunity, myDetails.data?.first.religiousBackground?.subCommunity),
                              (AppStrings.community, myDetails.data?.first.religiousBackground?.community),
                              (AppStrings.gothra, myDetails.data?.first.religiousBackground?.gothra),
                              (AppStrings.timeOfBirthLabel, toTime24(myDetails.data?.first.religiousBackground?.timeOfBirth)),
                              // Saved as "2001-07-06 00:00:00.000" — show the date only.
                              (AppStrings.dateOfBirthLabel, myDetails.data?.first.religiousBackground?.dateOfBirth?.split(RegExp(r'[ T]')).first),
                              (AppStrings.placeOfBirthLabel, myDetails.data?.first.religiousBackground?.placeOfBirth),
                              (AppStrings.motherTongue, myDetails.data?.first.religiousBackground?.motherTongue),
                            ].indexed)
                              ProfileDetailRow(label: label, value: value, accent: editIconColor, tone: i % 5),
                            const ReligiousPrivacyBoxes(),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ],
                  ),
                
                  const SizedBox(
                    height: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: ExpansionTile(
                          initiallyExpanded: true,
                          shape: const Border(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.locationBackground,
                                style: getMediumStyle(
                                  color: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                      onTap: () {
                                        locationBackgroundModal(context);
                                      },
                                      child: SvgPicture.asset(
                                        ImageAssets.editIcon,
                                        colorFilter: ColorFilter.mode(
                                          editIconColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  CustomToggleButton(),
                                ],
                              )
                            ],
                          ),
                          children: [
                            const Divider(
                              thickness: 1,
                            ),
                            for (final (i, (label, value)) in [
                              (AppStrings.country, myDetails.data?.first.locationBackground?.country),
                              (AppStrings.state, myDetails.data?.first.locationBackground?.state),
                              (AppStrings.currentLocation, myDetails.data?.first.locationBackground?.currentLocation),
                              (AppStrings.cityOfResidence, myDetails.data?.first.locationBackground?.cityOfResidence),
                              (AppStrings.nationality, myDetails.data?.first.locationBackground?.nationality),
                              (AppStrings.cityzenship, myDetails.data?.first.locationBackground?.citizenShip),
                              (AppStrings.residencyVisaStatus, myDetails.data?.first.locationBackground?.residencyVisaStatus),
                            ].indexed)
                              ProfileDetailRow(label: label, value: value, accent: editIconColor, tone: i % 5),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  PartnerPreferencesCard(
                    answers: myDetails.data?.first.onboardingAnswers ?? const {},
                    accent: editIconColor,
                  ),
                
                  const SizedBox(
                    height: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: ExpansionTile(
                          initiallyExpanded: true,
                          shape: const Border(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.educationAndFinancials,
                                style: getMediumStyle(
                                  color: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                      onTap: () {
                                        educationalBackgroundModal(context);
                                      },
                                      child: SvgPicture.asset(
                                        ImageAssets.editIcon,
                                        colorFilter: ColorFilter.mode(
                                          editIconColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  CustomToggleButton(),
                                ],
                              )
                            ],
                          ),
                          children: [
                            const Divider(
                              thickness: 1,
                            ),
                            for (final (tone, label, value) in [
                              (0, AppStrings.qualification, myDetails.data?.first.educationAndFinancial?.qualification),
                              (1, AppStrings.occupations, myDetails.data?.first.educationAndFinancial?.occupation),
                              (2, AppStrings.workingStatus, myDetails.data?.first.educationAndFinancial?.workingStatus),
                              (3, AppStrings.incomes, myDetails.data?.first.educationAndFinancial?.income),
                            ])
                              ProfileDetailRow(label: label, value: value, accent: editIconColor, tone: tone),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      MyInterestsCard(
                        interests:
                            myDetails.data?.first.interestAndHobbies ?? const [],
                        accent: editIconColor,
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 100,
                  ),
                
                ],
              ),
            ),
          );
        }));
  }
}

