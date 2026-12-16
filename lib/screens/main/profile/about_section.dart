import 'widgets/profile_detail_row.dart';
import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/resources/strings/app_strings.dart';
import 'package:wedlock_application/screens/controllers/connectionController.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/style/style.dart';
import '../../../resources/widgets/custom_button.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../controllers/socket/socket_controller.dart';
import '../../controllers/userType_Controller.dart';

class AboutSection extends StatelessWidget {
  final String fcmToken;
  final String uid;
  final String connectionUserId;
  const AboutSection({super.key , required this.fcmToken,required this.uid , required this.connectionUserId});

  @override
  Widget build(BuildContext context) {

    final MatchedProfileController profileController =
        Get.put(MatchedProfileController());

    final ConnectionController connectionController =
    Get.put(ConnectionController());

    final SocketController socketController = Get.put(SocketController());


    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();

    Color editColor = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;

    connectionController.getConnectionStatus(connectionUserId);

    AppSizes().init(context);
    double sectionWidth = AppSizes.screenHeight * 100;
    return Obx(() {
      if (profileController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      if (profileController.errorMessage.isNotEmpty) {
        return Center(child: Text(profileController.errorMessage.value));
      }

      final userDetails = profileController.userDetails.value;
      final status = connectionController.connectionStatus;
      final connectionType = connectionController.connectionType;
      final myId = userTypeController.userId.value;

      return Container(
          width: sectionWidth,
          decoration: const BoxDecoration(
              //color: Colors.black12
              ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: AppSizes.blockSizeHorizontal * 4,
                  right: AppSizes.blockSizeHorizontal * 4,
                  top: AppSizes.blockSizeHorizontal * 7,
                  bottom: AppSizes.blockSizeHorizontal * 3,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppStrings.about,
                      style: getBoldStyle(color: editColor),
                    ),

                    CustomButton(

                      label: () {
                        if (connectionType == "receiver" &&
                            status == "pending") {
                          return "Accept Request";
                        }

                        if (connectionType == "sender" &&
                            status == "pending") {
                          return "Cancel Request";
                        }

                        if (connectionType == "receiver" &&
                            status == "pending") {
                          return " Accept Request";
                        }

                        if (connectionType == "receiver" &&
                            status == "accepted") {
                          return "Remove";
                        }

                        if (connectionType == "sender" &&
                            status == "accepted") {
                          return "Remove";
                        }

                       return "Connect";
                      }(),

                      onPressed: () {
                        if (status == "no connection" && connectionType == "none") {
                          connectionController.addConnection(connectionUserId);

                        } else if (status == 'pending') {
                          if (connectionType == "receiver") {
                             connectionController.acceptConnectionFromProfile(connectionUserId);
                          } else {
                            connectionController.cancelConnectionFromProfile(connectionUserId);

                          }
                        } else if (status == 'accepted') {
                          connectionController.removeConnectionFromProfile(connectionUserId);

                        } else if (status == 'rejected') {
                          connectionController.addConnection(connectionUserId);
                        }
                      },

                      textColor: AppColor.whiteColor,
                      borderColor:status == "accepted"
                          ? Colors.redAccent
                          : (status == "pending" && connectionType == "receiver")
                          ? Colors.green
                          : AppColor.secondaryColor,
                      backgroundColor: status == "accepted"
                          ? Colors.redAccent
                          : (status == "pending" && connectionType == "receiver")
                          ? Colors.green
                          : AppColor.secondaryColor,

                      width: AppSizes.blockSizeHorizontal * 32,
                      height: AppSizes.blockSizeHorizontal * 10,
                      fontSize: AppSizes.blockSizeHorizontal * 4,
                      fontWeight: FontWeight.w200,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(AppSizes.blockSizeHorizontal * 4),
                child: Text(
                  userDetails.data?.first.basicLifestye?.about ?? '',
                  style: const TextStyle(color: WedlockPalette.gray600),
                ),
              ),
              ProfileDetailRow(label: AppStrings.religion, value: userDetails.data?.first.religiousBackground?.religion, accent: editColor, tone: 0),
              ProfileDetailRow(label: AppStrings.maritalStatus, value: userDetails.data?.first.basicLifestye?.maritalStatus, accent: editColor, tone: 1),
              ProfileDetailRow(label: AppStrings.postedBy, value: userDetails.data?.first.basicLifestye?.postedBy, accent: editColor, tone: 2),
              ProfileDetailRow(label: AppStrings.noOfChildren, value: userDetails.data?.first.basicLifestye?.numberOfChildren?.toString(), accent: editColor, tone: 3),
              const SizedBox(
                height: 20,
              )
            ],
          ));
    });
  }
}
