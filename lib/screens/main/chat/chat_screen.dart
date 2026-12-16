import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/routes/routes_name.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../../app/models/message/user_List_model.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/style/style.dart';
import '../../../resources/widgets/custom_button.dart';
import '../../../resources/widgets/profile_avatar.dart';
import '../../../resources/widgets/wedlock_app_bar.dart';
import '../../../resources/widgets/wedlock_empty_state.dart';
import '../../../theme/wedlock_theme.dart';
import '../../controllers/message/firebase_message_controller.dart';
import '../../controllers/message/message_firebase_services.dart';
import '../../controllers/userType_Controller.dart';
import '../main_screen.dart';

class ChatScreen extends StatelessWidget {
  final MessageController messageController = Get.put(MessageController());
  final FirebaseService firebaseService = FirebaseService();

  @override
  @override
  Widget build(BuildContext context) {
    final UserTypeController userTypeController = Get.put(UserTypeController());
    Color editColor = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;
    String formatTimestamp(String timestamp) {
      if (timestamp.isEmpty) {
        return '';
      }

      try {
        DateTime dateTime = DateTime.parse(timestamp);
        return DateFormat('HH:mm a').format(dateTime);
      } catch (e) {
        return 'Invalid time';
      }
    }

    Future<String?> getProfilePicture() async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString('profilePic');
    }

    return Scaffold(
      backgroundColor: WedlockLight.page,
      appBar: WedlockAppBar(
        title: 'Messages',
        actions: [
          WedlockAppBarAction(
            icon: Icons.add,
            semanticLabel: 'New message: pick a connection',
            // Connections tab (index 1) lists the people you can message.
            onTap: () => MainScreenState.goToTab(context, 1),
          ),
        ],
        avatar: GestureDetector(
          onTap: () => MainScreenState.openProfile(context),
          child: FutureBuilder<String?>(
            future: getProfilePicture(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey.shade200,
                  child: const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              } else if (snapshot.hasError ||
                  !snapshot.hasData ||
                  snapshot.data!.isEmpty) {
                return const CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                );
              } else {
                return CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage(snapshot.data!),
                );
              }
            },
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                WedlockSpace.gutter, 8, WedlockSpace.gutter, 8),
            child: SizedBox(
              height: 45,
              child: TextField(
                controller: messageController.searchController,
                onChanged: (value) {
                  messageController.onSearchChanged(value);
                },
                decoration: InputDecoration(
                    hintText: "Search",
                    filled: true,
                    fillColor: WedlockPalette.gray100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Colors.grey,
                    ),
                    suffixIcon: const Icon(
                      Icons.mic,
                      color: Colors.black,
                    )),
              ),
            ),
          ),
          StreamBuilder<List<UserModel>>(
            stream: firebaseService.getAllUsers(),
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const SizedBox.shrink();
              }
              final users = snapshot.data!;
              final currentUserId = FirebaseAuth.instance.currentUser?.uid;
              final matchedProfileController =
                  Get.find<MatchedProfileController>();
              final connectedUserIds =
                  matchedProfileController.connectionUserIds;

              return Obx(() {
                final filteredUsers = users
                    .where((user) =>
                        user.id != currentUserId &&
                        connectedUserIds.contains(user.userId) &&
                        (user.firstName.toLowerCase().contains(
                                messageController.searchTerm.value
                                    .toLowerCase()) ||
                            user.lastName.toLowerCase().contains(
                                messageController.searchTerm.value
                                    .toLowerCase())))
                    .toList();

                if (filteredUsers.isEmpty) {
                  return const SizedBox.shrink();
                }

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: WedlockSpace.gutter),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "People",
                            style: getMediumStyle(
                                color: AppColor.blackColor, fontSize: 15),
                          ),
                          Text(
                            "View All",
                            style: getMediumStyle(
                                color: editColor, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 112,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: filteredUsers.length,
                        itemBuilder: (context, index) {
                          final user = filteredUsers[index];
                          messageController.loadUnseenMessages(user.id);

                          // No Obx here: nothing in this item is observed during build
                          // (userType is read inside onTap), so Obx threw "improper use of GetX".
                          return GestureDetector(
                              onTap: () {
                                Get.toNamed(RouteName.messageScreen,
                                    parameters: {
                                      'receiverId': user.id,
                                      'userId': user.userId,
                                      'displayName': user.displayName,
                                      'profilePic': user.profilePic,
                                      'fcmToken': user.fcmToken,
                                      'userType': matchedProfileController
                                          .userType.value
                                    });
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Container(
                                  alignment: Alignment.center,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: ProfileAvatar(
                                          radious: 30,
                                          imageUrl: user.profilePic.isNotEmpty
                                              ? user.profilePic
                                              : 'assets/images/avatar.jpg',
                                          isOnline: user.isOnline,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 8.0, right: 8),
                                        child: SizedBox(
                                          width: 64,
                                          child: Text(user.firstName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                        },
                      ),
                    ),
                    const Divider(thickness: 1),
                  ],
                );
              });
            },
          ),
          Expanded(
            // StatefulBuilder so "Retry" can rebuild and re-subscribe to
            // a fresh users stream after an error.
            child: StatefulBuilder(builder: (context, reload) => StreamBuilder<List<UserModel>>(
              stream: firebaseService.getAllUsers(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: WedlockLight.brand),
                  );
                } else if (snapshot.hasError) {
                  return couldNotLoadMessages(onRetry: () => reload(() {}));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return noMessagesYet(
                    onFindPeople: () => MainScreenState.goToTab(context, 0),
                    accent: editColor,
                  );
                } else {
                  final users = snapshot.data!;
                  final currentUserId = FirebaseAuth.instance.currentUser?.uid;
                  final matchedController =
                      Get.find<MatchedProfileController>();
                  final connectedUserIds = matchedController.connectionUserIds;

                  final filteredUsers = users
                      .where((user) =>
                          user.id != currentUserId &&
                          connectedUserIds.contains(user.userId))
                      .toList();

                  if (filteredUsers.isEmpty) {
                    final term = messageController.searchTerm.value.trim();
                    if (term.isNotEmpty) {
                      return noConversationsMatch(term);
                    }
                    return noMessagesYet(
                      onFindPeople: () => MainScreenState.goToTab(context, 0),
                      accent: editColor,
                    );
                  }

                  return ListView.builder(
                    itemCount: filteredUsers.length,
                    itemBuilder: (context, index) {
                      final user = filteredUsers[index];
                      messageController.loadUnseenMessages(user.id);

                      return Obx(() {
                        final unseenCount =
                            messageController.unseenCount[user.id] ?? 0;
                        final lastMessage =
                            messageController.messages.isNotEmpty
                                ? messageController.messages.last
                                : {};
                        final timestamp = lastMessage['timestamp'] ?? '';
                        final formattedTime = formatTimestamp(timestamp);

                        return GestureDetector(
                          onTap: () {
                            Get.toNamed(RouteName.messageScreen, parameters: {
                              'receiverId': user.id,
                              'displayName': user.displayName,
                              'profilePic': user.profilePic,
                              'fcmToken': user.fcmToken
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircleAvatar(
                                    radius: 20,
                                    backgroundColor: Colors.cyan,
                                    child: ProfileAvatar(
                                      imageUrl: user.profilePic.isNotEmpty
                                          ? user.profilePic
                                          : 'assets/images/avatar.jpg',
                                      isOnline: user.isOnline,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      right: 8.0, top: 8, bottom: 8, left: 4),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(user.displayName,
                                          style: getBoldStyle16(
                                              color: Colors.black)),
                                      Text(lastMessage['text'] ?? '',
                                          style: getMediumStyle(
                                              color: Colors.grey)),
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(formattedTime.isNotEmpty
                                          ? formattedTime
                                          : ''),
                                      Visibility(
                                        visible: unseenCount > 0,
                                        child: CustomButton(
                                          label: "$unseenCount",
                                          onPressed: () {},
                                          borderRadius: 50,
                                          borderColor: AppColor.secondaryColor,
                                          textColor: Colors.white,
                                          height: 25,
                                          width: 25,
                                          backgroundColor:
                                              AppColor.secondaryColor,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      });
                    },
                  );
                }
              },
            )),
          ),
        ],
      ),
    );
  }
}
