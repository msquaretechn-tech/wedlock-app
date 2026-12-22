import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'dart:convert';
import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../resources/assets/image_assets.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../utils/utils.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../../../app/app_size_config.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_button.dart';
import '../../../controllers/call_controller.dart';
import '../../../controllers/connectionController.dart';
import '../../../controllers/matched_profile_controller.dart';
import '../../../controllers/userType_Controller.dart';
import '../../services/web_call_listener.dart';

class SliderSection extends StatefulWidget {
  final String fcmToken;
  final String uid;
  final String callID;

  SliderSection({Key? key , required this.fcmToken,required this.uid,required this.callID}) : super(key: key);

  @override
  State<SliderSection> createState() => _SliderSectionState();
}

class _SliderSectionState extends State<SliderSection> {
  final PageController _controller = PageController();
  bool isLastPage = false;
  bool isBack = false;
  final CallController callController = Get.put(CallController());

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final MatchedProfileController profileController =
        Get.put(MatchedProfileController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();
    final ConnectionController connectionController =
    Get.put(ConnectionController());

    return Scaffold(
      body: Obx(() {

        callController.getCallDuration(widget.uid);

        if (profileController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (profileController.errorMessage.isNotEmpty) {
          return Center(child: Text(profileController.errorMessage.value));
        }

        final userDetails = profileController.userDetails.value;
        final profileImage = userDetails.data?.first.profileImage;
        final receiverDisplayName =
            userDetails.data?.first.basicLifestye?.displayName ?? '';
        final profileUserType = profileController.userDetails.value.data?.first.userType;
        String myType = userTypeController.userType.value;

        double sigmaX;
        double sigmaY;

        if (myType == "Exclusive"){
          sigmaX = 0;
          sigmaY = 0;
        }else if(myType == "Standard"){
          sigmaX = 4;
          sigmaY = 4;
        }else if(myType == "Premium" && profileUserType == "Premium"){
          sigmaX = 0;
          sigmaY = 0;
        }else if(myType == "Premium" && profileUserType == "Exclusive"){
          sigmaX = 4;
          sigmaY = 4;
        }else if(myType == "Premium" && profileUserType == "Standard"){
          sigmaX = 0;
          sigmaY = 0;
        }else{
          sigmaX = 4;
          sigmaY = 4;
        }




        return Stack(
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: profileImage?.length ?? 0,
              onPageChanged: (value) {
                setState(() {});
              },
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    // The image that will be blurred
                    Image.network(
                      profileImage![index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                    // Apply blur effect
                    ClipRect(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: sigmaX, sigmaY: sigmaY),
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          color: Colors.black.withOpacity(0.2), // Optional: Add a color overlay
                        ),
                      ),
                    ),
                  ],
                );
              },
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
              top: AppSizes.blockSizeVertical * 5,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.white),
                      margin: const EdgeInsets.symmetric(horizontal: 1.0),
                      child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                          }),
                    ),
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: AppColor.whiteColor),
                      margin: const EdgeInsets.symmetric(horizontal: 1.0),
                      child: PopupMenuButton<int>(
                        icon: Center(
                          child: SizedBox(
                            height: 20,
                            width: 20,
                            child: SvgPicture.asset(
                              ImageAssets.iconThreeDots,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        onSelected: (value) {
                          // Handle the selected menu item
                          switch (value) {
                            case 0:

                              /*showModalBottomSheet(
                                context: context,
                                builder: (BuildContext context) {
                                  return Container(
                                    height: 350,
                                    width: AppSizes.screenWidth,
                                    padding: const EdgeInsets.all(8.0),
                                    decoration: const BoxDecoration(
                                      color: Colors.black12,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(20)),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Center(
                                            child: Text(
                                          AppStrings.sFhareProfile,
                                          style: getBoldStyle16(
                                              color: Colors.black),
                                        )),
                                        const Divider(
                                          thickness: 1,
                                          color: Colors.grey,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(1),
                                          child: SizedBox(
                                            height: 80,
                                            child: ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount:
                                                  20, // Number of items in the list
                                              itemBuilder: (context, index) {
                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Column(
                                                    children: [
                                                      const CircleAvatar(
                                                        backgroundImage: AssetImage(
                                                            ImageAssets.avatar),
                                                      ),
                                                      Text(
                                                        "Name Here",
                                                        style: getMediumStyle(
                                                            color:
                                                                Colors.black),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                        Text(
                                          AppStrings.socialMedia,
                                          style: getMediumStyle(
                                              color: Colors.black),
                                        ),
                                        Flexible(
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      height: 60,
                                                      width: 60,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          color: AppColor
                                                              .secondaryColor),
                                                      // margin: const EdgeInsets.symmetric(horizontal: 1.0),
                                                      child: IconButton(
                                                        icon: const Icon(
                                                          Icons.camera_alt,
                                                          color: Colors.white,
                                                          size: 30,
                                                        ),
                                                        onPressed: () {},
                                                      ),
                                                    ),
                                                    Text(
                                                      AppStrings.camera,
                                                      style: getMediumStyle(
                                                          color: Colors.black),
                                                    )
                                                  ],
                                                ),
                                                Column(
                                                  //crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      height: 60,
                                                      width: 60,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          color: AppColor
                                                              .secondaryColor),
                                                      margin: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 1.0),
                                                      child: IconButton(
                                                          icon: const Icon(
                                                            Icons.mic,
                                                            color: Colors.white,
                                                            size: 30,
                                                          ),
                                                          onPressed: () {}),
                                                    ),
                                                    Text(
                                                      AppStrings.record,
                                                      style: getMediumStyle(
                                                          color: Colors.black),
                                                    )
                                                  ],
                                                ),
                                                Column(
                                                  //crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      height: 60,
                                                      width: 60,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          color: AppColor
                                                              .secondaryColor),
                                                      margin: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 1.0),
                                                      child: IconButton(
                                                          icon: const Icon(
                                                            Icons.person,
                                                            color: Colors.white,
                                                            size: 30,
                                                          ),
                                                          onPressed: () {}),
                                                    ),
                                                    Text(
                                                      AppStrings.contact,
                                                      style: getMediumStyle(
                                                          color: Colors.black),
                                                    )
                                                  ],
                                                ),
                                                Column(
                                                  //crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      height: 60,
                                                      width: 60,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          color: AppColor
                                                              .secondaryColor),
                                                      margin: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 1.0),
                                                      child: IconButton(
                                                          icon: const Icon(
                                                            Icons.mic,
                                                            color: Colors.white,
                                                            size: 30,
                                                          ),
                                                          onPressed: () {}),
                                                    ),
                                                    Text(
                                                      AppStrings.record,
                                                      style: getMediumStyle(
                                                          color: Colors.black),
                                                    )
                                                  ],
                                                ),
                                                Column(
                                                  //crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      height: 60,
                                                      width: 60,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          color: AppColor
                                                              .secondaryColor),
                                                      margin: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 1.0),
                                                      child: IconButton(
                                                          icon: const Icon(
                                                            Icons.person,
                                                            color: Colors.white,
                                                            size: 30,
                                                          ),
                                                          onPressed: () {}),
                                                    ),
                                                    Text(
                                                      AppStrings.contact,
                                                      style: getMediumStyle(
                                                          color: Colors.black),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Center(
                                          child: CustomButton(
                                            fontSize: 12,
                                            height: 40,
                                            width: 330,
                                            borderColor: Colors.white,
                                            label: AppStrings.copy,
                                            onPressed: () {
                                              Get.toNamed(RouteName
                                                  .subscriptionPlanScreen);
                                            },
                                            backgroundColor:
                                                AppColor.activeColor,
                                            textColor: AppColor.blackColor,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Center(
                                          child: CustomButton(
                                            fontSize: 12,
                                            height: 40,
                                            width: 330,
                                            borderColor: Colors.white,
                                            label: AppStrings.addToReadingList,
                                            onPressed: () {
                                              Get.toNamed(RouteName
                                                  .subscriptionPlanScreen);
                                            },
                                            backgroundColor:
                                                AppColor.activeColor,
                                            textColor: AppColor.blackColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );*/

                              break;
                            case 1:
                              showModalBottomSheet(
                                context: context,
                                builder: (BuildContext context) {
                                  return Container(
                                    height: AppSizes.blockSizeHorizontal * 80,
                                    width: AppSizes.screenWidth,
                                    padding: const EdgeInsets.all(8.0),
                                    decoration: const BoxDecoration(
                                      color: Colors.black12,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Center(
                                            child: Text(
                                          "Block ${receiverDisplayName}",
                                          style:
                                              getBoldStyle(color: Colors.black),
                                        )),
                                        const Divider(
                                          thickness: 1,
                                          color: Colors.grey,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 16, right: 16),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 8.0, right: 10),
                                                child: Container(
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.rectangle,
                                                      border: Border.all(
                                                        color: Colors.white,
                                                        width: 2.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              50.0),
                                                      color: WedlockPalette.blue25,
                                                    ),
                                                    child: const Icon(
                                                      Icons.check,
                                                      size: 20.0,
                                                      color: AppColor
                                                          .secondaryColor,
                                                    )),
                                              ),
                                               const Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding: EdgeInsets.only(
                                                          top: 8.0, left: 4),
                                                      child: Text(
                                                        AppStrings.theyWillNotAbleToSee,
                                                        style: TextStyle(
                                                          fontSize: 12.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.black54,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 16, right: 16),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 8.0, right: 10),
                                                child: Container(
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.rectangle,
                                                      border: Border.all(
                                                        color: Colors.white,
                                                        width: 2.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              50.0),
                                                      color: WedlockPalette.blue25,
                                                    ),
                                                    child: const Icon(
                                                      Icons.check,
                                                      size: 20.0,
                                                      color: AppColor
                                                          .secondaryColor,
                                                    )),
                                              ),
                                              const Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding: EdgeInsets.only(
                                                          top: 8.0, left: 4),
                                                      child: Text(
                                                        AppStrings.theyWillNotAbleToSee,
                                                        style: TextStyle(
                                                          fontSize: 12.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.black54,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 16, right: 16, bottom: 20),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 8.0, right: 10),
                                                child: Container(
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.rectangle,
                                                      border: Border.all(
                                                        color: Colors.white,
                                                        width: 2.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              50.0),
                                                      color: WedlockPalette.blue25,
                                                    ),
                                                    child: const Icon(
                                                      Icons.check,
                                                      size: 20.0,
                                                      color: AppColor
                                                          .secondaryColor,
                                                    )),
                                              ),
                                              const Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding: EdgeInsets.only(
                                                          top: 8.0, left: 4),
                                                      child: Text(
                                                        AppStrings.theyWillNotAbleToSee,
                                                        style: TextStyle(
                                                          fontSize: 12.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.black54,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(10),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 10),
                                                child: CustomButton(
                                                  fontSize: 12,
                                                  height: 40,
                                                  width: AppSizes
                                                          .blockSizeHorizontal *
                                                      40,
                                                  borderColor: Colors.grey,
                                                  label: AppStrings.cancel,
                                                  onPressed: () {
                                                  },
                                                  backgroundColor:
                                                      AppColor.activeColor,
                                                  textColor:
                                                      AppColor.blackColor,
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 18),
                                                child: CustomButton(
                                                  fontSize: 12,
                                                  width: AppSizes
                                                          .blockSizeHorizontal *
                                                      40,
                                                  height: 40,
                                                  borderColor: Colors.red,
                                                  label: AppStrings.yesBlock,
                                                  onPressed: () {
                                                    //Get.toNamed(RouteName.subscriptionPlanScreen);
                                                  },
                                                  backgroundColor: Colors.red,
                                                  textColor:
                                                      AppColor.whiteColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                              break;
                            case 2:
                              break;
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                              value: 0,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(AppStrings.shareProfile),
                                  Icon(Icons.arrow_downward_rounded),
                                ],
                              )),
                          const PopupMenuItem(
                              value: 1,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(AppStrings.block),
                                  Icon(Icons.arrow_downward_rounded),
                                ],
                              )),
                          const PopupMenuItem(
                              value: 2,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(AppStrings.report),
                                  Icon(Icons.arrow_downward_rounded),
                                ],
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              top: AppSizes.blockSizeVertical * 13,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () async{
                        SharedPreferences prefs = await SharedPreferences.getInstance();
                        int totalCallDuration = prefs.getInt("totalCallDuration") ?? 0;
                        String callerImage = prefs.getString(PreferencesString.profilePic) ?? "";

                        if((myType == "Exclusive" && totalCallDuration >= 1200) ||
                        (myType == "Premium" && totalCallDuration >= 900)){
                          Utils.snackBar("Call Limit","You have crossed your call limit");

                        }else{

                          if (myType == "Exclusive" && connectionController.connectionStatus.value == "accepted"){
                            startCall(
                                widget.uid,
                                receiverDisplayName.isNotEmpty
                                    ? receiverDisplayName
                                    : "UnKnown",
                                false,
                                callerImage,
                                profileImage.first );
                          }else if(myType == "Standard"){
                            Utils.snackBar("Warning","This is a Premium feature. Upgrade to Premium, or see whether you qualify for Exclusive.");
                          }else if(myType == "Premium" && profileUserType == "Premium" && connectionController.connectionStatus == "accepted"){
                            startCall(
                                widget.uid,
                                receiverDisplayName.isNotEmpty
                                    ? receiverDisplayName
                                    : "UnKnown",
                                false,
                                callerImage,
                                profileImage.first);

                          }else if(myType == "Premium" && profileUserType == "Exclusive" && connectionController.connectionStatus.value == "accepted"){
                            startCall(
                                widget.uid,
                                receiverDisplayName.isNotEmpty
                                    ? receiverDisplayName
                                    : "UnKnown",
                                false,
                                callerImage,
                                profileImage.first);
                          }else if(myType == "Premium" && profileUserType == "Standard" && connectionController.connectionStatus.value == "accepted"){
                            startCall(
                                widget.uid,
                                receiverDisplayName.isNotEmpty
                                    ? receiverDisplayName
                                    : "UnKnown",
                                false,
                                callerImage,
                                profileImage.first);
                          }else{
                            Utils.snackBar("Warning","This is a Premium feature. Upgrade to Premium, or see whether you qualify for Exclusive.");
                          }

                        }

                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: AppColor.whiteColor),
                        margin: const EdgeInsets.symmetric(horizontal: 1.0),
                        child: Center(
                          child: SizedBox(
                            height: 20,
                            width: 20,
                            child: SvgPicture.asset(
                              ImageAssets.iconCall,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: AppSizes.blockSizeVertical * 21,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () async{

                        SharedPreferences prefs = await SharedPreferences.getInstance();
                        int totalCallDuration = prefs.getInt("totalCallDuration") ?? 0;
                        String  callerImage = prefs.getString(PreferencesString.profilePic) ?? "";

                        if((myType == "Exclusive" && totalCallDuration >= 1200) ||
                            (myType == "Premium" && totalCallDuration >= 900)){
                          Utils.snackBar("Call Limit","you have crossed your call limit");

                        }else{

                          if (myType == "Exclusive" && connectionController.connectionStatus.value == "accepted"){
                            startCall(
                                widget.uid,
                                receiverDisplayName.isNotEmpty
                                    ? receiverDisplayName
                                    : "UnKnown",
                                true,
                                callerImage,
                                profileImage.first);
                          }else if(myType == "Standard"){
                            Utils.snackBar("Warning","This is a Premium feature. Upgrade to Premium, or see whether you qualify for Exclusive.");
                          }else if(myType == "Premium" && profileUserType == "Premium" && connectionController.connectionStatus.value == "accepted"){
                            startCall(
                                widget.uid,
                                receiverDisplayName.isNotEmpty
                                    ? receiverDisplayName
                                    : "UnKnown",
                                true,
                                callerImage,
                                profileImage.first);

                          }else if(myType == "Premium" && profileUserType == "Exclusive" && connectionController.connectionStatus.value == "accepted"){
                            startCall(
                                widget.uid,
                                receiverDisplayName.isNotEmpty
                                    ? receiverDisplayName
                                    : "UnKnown",
                                true,
                                callerImage,
                                profileImage.first);
                          }else if(myType == "Premium" && profileUserType == "Standard" && connectionController.connectionStatus.value == "accepted"){
                            startCall(
                                widget.uid,
                                receiverDisplayName.isNotEmpty
                                    ? receiverDisplayName
                                    : "UnKnown",
                                true,
                                callerImage,
                                profileImage.first);
                          }else{
                            Utils.snackBar("Warning","This is a Premium feature. Upgrade to Premium, or see whether you qualify for Exclusive.");
                          }
                        }
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: AppColor.whiteColor),
                        margin: const EdgeInsets.symmetric(horizontal: 1.0),
                        child: Center(
                          child: SizedBox(
                            height: 20,
                            width: 20,
                            child: SvgPicture.asset(
                              ImageAssets.iconVideoCall,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
           /* Positioned(
              top: AppSizes.blockSizeVertical * 29,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        startCall(
                            widget.uid,
                            receiverDisplayName.isNotEmpty
                                ? receiverDisplayName
                                : "UnKnown",
                            true);
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: AppColor.whiteColor),
                        margin: const EdgeInsets.symmetric(horizontal: 1.0),
                        child: Center(
                          child: SizedBox(
                            height: 20,
                            width: 20,
                            child: SvgPicture.asset(
                              ImageAssets.iconChat,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),*/

            Positioned(
              top: AppSizes.blockSizeVertical * 54,
              left: 0,
              right: 0,
              child: Container(
                height: AppSizes.blockSizeVertical * 12,
                decoration: BoxDecoration(
                  color: WedlockPalette.gray700a80,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(AppSizes.blockSizeVertical * 0),
                    bottomRight:
                        Radius.circular(AppSizes.blockSizeVertical * 0),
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
                            Utils.truncateText(
                                userDetails.data?.first.basicLifestye
                                        ?.displayName ??
                                    '',
                                15),
                            style: TextStyle(
                                color: AppColor.whiteColor,
                                fontSize: AppSizes.blockSizeHorizontal * 7),
                          ),
                          SizedBox(width: AppSizes.blockSizeHorizontal * 2),
                          Text(
                            userDetails.data?.first.basicLifestye?.age ?? '',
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
                        userDetails.data?.first.educationAndFinancial
                                ?.occupation ??
                            '',
                        style: TextStyle(
                            color: AppColor.whiteColor,
                            fontSize: AppSizes.blockSizeHorizontal * 4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  void startCall(
      String receiverID,
      String receiverName,
      bool isVideoCall,
      String callerImage,
      String calleeImage,
      ) async {
    final callId = DateTime.now().millisecondsSinceEpoch.toString();

    final customData = jsonEncode({
      'callerImage': callerImage,
      'calleeImage': calleeImage,
    });

    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Must be the Firebase uid, the same ID MainScreen gives Zego and the ID
    // other users call. The prefs 'userId' is the server ID, which is different;
    // using it here switched this phone's Zego identity and incoming calls stopped.
    String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
    String currentUserName = prefs.getString(PreferencesString.displayName) ?? "User";

    debugPrint("=============== [ZEGO CALL OUTGOING (SLIDER)] ===============");
    debugPrint("Caller ID (Flutter User) : '$currentUserId'");
    debugPrint("Receiver ID (Target User): '$receiverID'");
    debugPrint("Receiver Name            : '$receiverName'");
    debugPrint("Call ID                  : '$callId'");
    debugPrint("Is Video Call            : $isVideoCall");
    debugPrint("=============================================================");

    if (currentUserId.isNotEmpty) {
      await ZegoUIKitPrebuiltCallInvitationService().init(
        appID: AppStrings.zegoAppId,
        appSign: AppStrings.zegoAppSign,
        userID: currentUserId,
        userName: currentUserName,
        plugins: [ZegoUIKitSignalingPlugin()],
      );
    }

    bool zegoSent = false;
    try {
      bool isSuccess = await ZegoUIKitPrebuiltCallInvitationService().send(
        callID: callId,
        invitees: [
          ZegoCallUser(receiverID, receiverName)
        ], // Receiver's ID and name
        isVideoCall: isVideoCall,
        customData: customData, // Pass serialized string here
      );
      zegoSent = isSuccess;
      debugPrint("🟢 Zego Call Send Success Result: $isSuccess");
    } catch (e, stackTrace) {
      debugPrint("🔴 Zego Call Send Exception: $e");
      debugPrint("StackTrace: $stackTrace");
    }

    // Also ring the person on the website (it listens on Firebase calls/).
    // App users still ring through the Zego invitation above.
    await WebCallListener.instance.startOutgoing(
      receiverUid: receiverID,
      receiverName: receiverName,
      isVideo: isVideoCall,
      zegoRinging: zegoSent,
    );
  }

}

