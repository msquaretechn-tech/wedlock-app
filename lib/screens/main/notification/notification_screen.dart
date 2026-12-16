import 'package:wedlock_application/resources/widgets/wedlock_app_bar.dart';
import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/screens/controllers/connectionController.dart';
import 'package:wedlock_application/screens/controllers/notification_controller.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/fonts/app_fonts.dart';
import '../../../resources/widgets/custom_button.dart';
import '../../../resources/widgets/profile_avatar.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationController notificationController = Get.put(
      NotificationController(),
    );
    final ConnectionController connectionController = Get.put(
      ConnectionController(),
    );

    notificationController.getAllNotification();

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: const Text(
            AppStrings.notification,
            style: WedlockAppBar.pageTitle,
          ),
        ),
        body: Container(
          color: WedlockPalette.gray50,
          child: Obx(() {
            if (notificationController.notifications.isEmpty) {
              return const Center(child: Text(AppStrings.noNotification));
            } else {
              return ListView.builder(
                itemCount: notificationController.notifications.length,
                itemBuilder: (context, index) {
                  final notification =
                      notificationController.notifications[index];
                  final isRequest = notification.title == "Connection Request";
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProfileAvatar(
                            imageUrl:
                                notification.body?.senderImage ??
                                'assets/images/avatar.jpg',
                            isOnline: true,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        notification.title ?? '',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontFamily:
                                              FontConstants.fontFamilyProxima,
                                          color: WedlockPalette.gray600,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    if (notification.createdAt != null)
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8),
                                        child: Text(
                                          formatTimestamp(
                                            notification.createdAt!,
                                          ),
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Colors.black45,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  notification.message ?? '',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: WedlockPalette.gray600,
                                    fontFamily: FontConstants.fontFamilyProxima,
                                    fontSize: 12.5,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                if (isRequest)
                                  Row(
                                    children: [
                                      Expanded(
                                        child: CustomButton(
                                          label: "Accept",
                                          onPressed: () {
                                            connectionController
                                                .acceptConnection(
                                                  notification.body!.senderId!,
                                                  notification.notificationId!,
                                                );
                                          },
                                          textColor: AppColor.whiteColor,
                                          borderColor: AppColor.secondaryColor,
                                          backgroundColor:
                                              AppColor.secondaryColor,
                                          width: double.infinity,
                                          height: 38,
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: CustomButton(
                                          label: "Reject",
                                          onPressed: () {
                                            connectionController
                                                .rejectConnection(
                                                  notification.body!.senderId!,
                                                  notification.notificationId!,
                                                );
                                          },
                                          textColor: AppColor.whiteColor,
                                          borderColor: Colors.redAccent,
                                          backgroundColor: Colors.redAccent,
                                          width: double.infinity,
                                          height: 38,
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  )
                                else
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: InkWell(
                                      onTap: () => notificationController
                                          .deleteNotification(
                                            notification.notificationId!,
                                          ),
                                      child: const Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 6,
                                        ),
                                        child: Text(
                                          "Remove",
                                          style: TextStyle(
                                            color: Colors.redAccent,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12.5,
                                          ),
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
                  );
                },
              );
            }
          }),
        ),
      ),
    );
  }

  String formatTimestamp(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${time.day.toString().padLeft(2, '0')}/${time.month.toString().padLeft(2, '0')}/${time.year}';
  }
}
