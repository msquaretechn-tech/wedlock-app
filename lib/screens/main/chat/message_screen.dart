import 'dart:async';
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wedlock_application/screens/controllers/matched_profile_controller.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../screens/controllers/message/typing_services.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/style/style.dart';
import '../../../resources/widgets/profile_avatar.dart';
import '../../../utils/utils.dart';
import '../../controllers/call_controller.dart';
import '../../controllers/connectionController.dart';
import '../../controllers/message/firebase_message_controller.dart';
import '../../controllers/message/message_firebase_services.dart';
import '../../controllers/userType_Controller.dart';
import '../notification/send_notification.dart';
import '../services/web_call_listener.dart';

class MessageScreen extends StatefulWidget {
  @override
  _MessageScreenState createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  final MessageController messageController = Get.put(MessageController());
  final TypingService typingService = TypingService();
  final FirebaseService firebaseService = FirebaseService();
  final TextEditingController _messageController = TextEditingController();

  bool _isTyping = false;
  late String receiverId;
  late String receiverIdForCall;
  late String receiverDisplayName;
  late String fcmToken;
  late String receiverProfilePic;

  late final StreamSubscription<bool> _typingStatusSubscription;

  //final notificationService = NotificationService();
  SendNotificationService notificationService = SendNotificationService();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _textController = TextEditingController();
  late final currentUserId;

  @override
  void initState() {
    super.initState();
    currentUserId = FirebaseAuth.instance.currentUser?.uid;
    receiverId = Get.parameters[AppStrings.receiverId] ?? '';
    receiverIdForCall = Get.parameters[AppStrings.userId] ?? '';
    receiverDisplayName = Get.parameters[AppStrings.varDisplayName] ?? '';
    fcmToken = Get.parameters[AppStrings.fcmToken] ?? '';
    receiverProfilePic = Get.parameters[AppStrings.profilePic] ?? '';
    messageController.loadMessages(receiverId);
    messageController.loadUnseenMessages(receiverId);

    _typingStatusSubscription =
        typingService.getTypingStatus(receiverId).listen((isTyping) {
      if (mounted) {
        setState(() {
          messageController.updateTypingStatus(isTyping);
        });
      }
    });

    _messageController.addListener(() {
      setState(() {
        _isTyping = _messageController.text.isNotEmpty;
      });
    });

    firebaseService.markMessagesAsSeen(receiverId);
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
    String currentUserId = prefs.getString(PreferencesString.userId) ?? "Unknown";

    debugPrint("=============== [ZEGO CALL OUTGOING LOG] ===============");
    debugPrint("Caller ID (Flutter User) : '$currentUserId'");
    debugPrint("Receiver ID (Target User): '$receiverID'");
    debugPrint("Receiver Name            : '$receiverName'");
    debugPrint("Call ID                  : '$callId'");
    debugPrint("Is Video Call            : $isVideoCall");
    debugPrint("Custom Data Payload      : $customData");
    debugPrint("========================================================");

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


  @override
  void dispose() {
    _typingStatusSubscription.cancel();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    MatchedProfileController matchedProfileController =
        Get.put(MatchedProfileController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();
    final ConnectionController connectionController =
    Get.put(ConnectionController());

    matchedProfileController.getUserDetails(receiverIdForCall);

    final CallController callController = Get.put(CallController());

    String formatTimestamp(String timestamp) {
      if (timestamp.isEmpty) {
        return 'No time';
      }

      try {
        DateTime dateTime = DateTime.parse(timestamp);
        return DateFormat('HH:mm a').format(dateTime);
      } catch (e) {
        return 'Invalid time';
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: false,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: const Icon(Icons.arrow_back)),
            const SizedBox(
              width: 10,
            ),
            GestureDetector(
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0, left: 0),
                child: ProfileAvatar(
                  imageUrl: receiverProfilePic.isNotEmpty
                      ? receiverProfilePic
                      : 'assets/images/avatar.jpg',
                  isOnline: true,
                ),
              ),
            ),
            const SizedBox(
              width: 5,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: receiverDisplayName.isNotEmpty
                        ? receiverDisplayName
                        : "User",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: AppColor.blackColor,
                    ),
                    children: const <InlineSpan>[
                      TextSpan(
                        text: '',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w200,
                        ),
                      )
                    ],
                  ),
                ),
                Obx(() {
                  final isTyping = messageController.isTyping.value;
                  return isTyping
                      ? Padding(
                          padding: const EdgeInsets.only(left: 0),
                          child: Text('Typing...',
                              style: getMediumStyle(
                                  color: AppColor.secondaryColor,
                                  fontSize: 12)))
                      : Text(
                          "",
                          style:
                              getMediumStyle(color: Colors.grey, fontSize: 12),
                        );
                }),
              ],
            ),
          ],
        ),
        actions: [
          GestureDetector(
            onTap: () async {
              debugPrint("👉 [CALL BUTTON CLICKED] Video Call button pressed!");
              SharedPreferences prefs = await SharedPreferences.getInstance();
              String? senderName =
                  prefs.getString(PreferencesString.displayName);
              String? senderImage =
                  prefs.getString(PreferencesString.profilePic);
              String myType = userTypeController.userType.value;
              String profileUserType = matchedProfileController.userType.value;

              debugPrint("Video Call Check -> MyType: '$myType', TargetType: '$profileUserType', ReceiverId: '$receiverId'");

              if (myType == "Exclusive") {
                startCall(
                    receiverId,
                    receiverDisplayName.isNotEmpty
                        ? receiverDisplayName
                        : "Unknown",
                    true,
                    senderImage ?? "",
                    receiverProfilePic);

              } else if (myType == "Standard") {
                debugPrint("⚠️ Call skipped: User is on Standard subscription plan.");
                Utils.snackBar("Warning","This is a Premium feature. Upgrade to Premium, or see whether you qualify for Exclusive.");
              } else if (myType == "Premium" && profileUserType == "Premium") {
                startCall(
                    receiverId,
                    receiverDisplayName.isNotEmpty
                        ? receiverDisplayName
                        : "Unknown",
                    true,
                    senderImage ?? "",
                    receiverProfilePic);

              } else if (myType == "Premium" &&
                  profileUserType == "Exclusive") {
                startCall(
                    receiverId,
                    receiverDisplayName.isNotEmpty
                        ? receiverDisplayName
                        : "Unknown",
                    true,
                    senderImage ?? "",
                    receiverProfilePic);

              } else if (myType == "Premium" && profileUserType == "Standard") {
                startCall(
                    receiverId,
                    receiverDisplayName.isNotEmpty
                        ? receiverDisplayName
                        : "Unknown",
                    true,
                    senderImage ?? "",
                    receiverProfilePic);

              } else {
                debugPrint("⚠️ Call skipped: User plan '$myType' or Target plan '$profileUserType' restricted call.");
                Utils.snackBar("Warning","This is a Premium feature. Upgrade to Premium, or see whether you qualify for Exclusive.");
              }
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: SizedBox(
                height: 20,
                width: 20,
                child: SvgPicture.asset(
                  ImageAssets.iconVideoCall,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              debugPrint("👉 [CALL BUTTON CLICKED] Voice Call button pressed!");
              SharedPreferences prefs = await SharedPreferences.getInstance();
              String? senderName =
                  prefs.getString(PreferencesString.displayName);
              String? senderImage =
                  prefs.getString(PreferencesString.profilePic);
              String myType = userTypeController.userType.value;
              String profileUserType = matchedProfileController.userType.value;

              debugPrint("Voice Call Check -> MyType: '$myType', TargetType: '$profileUserType', ReceiverId: '$receiverId'");

              if (myType == "Exclusive" ) {
                startCall(
                    receiverId,
                    receiverDisplayName.isNotEmpty
                        ? receiverDisplayName
                        : "Unknown",
                    false,
                    senderImage ?? "",
                    receiverProfilePic);

              } else if (myType == "Standard") {
                debugPrint("⚠️ Call skipped: User is on Standard subscription plan.");
                Utils.snackBar("Warning","This is a Premium feature. Upgrade to Premium, or see whether you qualify for Exclusive.");
              } else if (myType == "Premium" && profileUserType == "Premium") {
                startCall(
                    receiverId,
                    receiverDisplayName.isNotEmpty
                        ? receiverDisplayName
                        : "Unknown",
                    false,
                    senderImage ?? "",
                    receiverProfilePic);

              }
              else if (myType == "Premium" && profileUserType == "Standard") {
                startCall(
                    receiverId,
                    receiverDisplayName.isNotEmpty
                        ? receiverDisplayName
                        : "Unknown",
                    false,
                    senderImage ?? "",
                    receiverProfilePic);

              }
               else {
                debugPrint("⚠️ Call skipped: User plan '$myType' or Target plan '$profileUserType' restricted call.");
                Utils.snackBar("Warning","This is a Premium feature. Upgrade to Premium, or see whether you qualify for Exclusive.");
              }
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20.0, left: 10),
              child: SizedBox(
                height: 20,
                width: 20,
                child: SvgPicture.asset(
                  ImageAssets.iconPhone,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                final messages =
                    messageController.messages.toList().map((message) {
                  return Map<String, dynamic>.from(message);
                }).toList();
        
                final filteredMessages = _filterMessagesByTime(
                    messages, DateTime.now().subtract(const Duration(days: 1)));
        
                filteredMessages.sort((a, b) => _parseDateTime(a['timestamp'])
                    .compareTo(_parseDateTime(b['timestamp'])));
        
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (_scrollController.hasClients) {
                    _scrollController
                        .jumpTo(_scrollController.position.maxScrollExtent);
                  }
                });
        
                return ListView.builder(
                  controller: _scrollController,
                  reverse: false, // Ensure scrolling works
                  itemCount: filteredMessages.length,
                  itemBuilder: (context, index) {
                    final message = filteredMessages[index];
                    final isCurrentUser = message['senderId'] == currentUserId;
        
                    return Padding(
                      padding:
                          const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                      child: Align(
                        alignment: isCurrentUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: isCurrentUser
                              ? CrossAxisAlignment.end
                              : CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              margin: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                color: isCurrentUser
                                    ? AppColor.secondaryColor
                                    : Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: const Radius.circular(12),
                                  topRight: const Radius.circular(12),
                                  bottomLeft: isCurrentUser
                                      ? const Radius.circular(12)
                                      : Radius.zero,
                                  bottomRight: isCurrentUser
                                      ? Radius.zero
                                      : const Radius.circular(12),
                                ),
                              ),
                              child: IntrinsicWidth(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      message['text'],
                                      style: TextStyle(
                                        color: isCurrentUser
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Align(
                                      alignment: Alignment.topRight,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            formatTimestamp(message['timestamp']),
                                            style: TextStyle(
                                              color: isCurrentUser
                                                  ? Colors.white70
                                                  : Colors.black54,
                                              fontSize: 12,
                                            ),
                                          ),
                                          if (isCurrentUser)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 5.0),
                                              child: Icon(
                                                message['seen']
                                                    ? Icons.done_all
                                                    : Icons.done,
                                                size: 16,
                                                color: message['seen']
                                                    ? Colors.green
                                                    : Colors.white70,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: _buildTextComposer(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextComposer(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 80,
        child: Row(
          children: <Widget>[
            Flexible(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  height: 90,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey), // Gray border color
                    borderRadius: BorderRadius.circular(10), // Rounded corners
                  ),
                  child: TextField(
                    controller: _messageController,
                    onChanged: (text) {
                      final isTyping = text.isNotEmpty;
                      typingService.setTypingStatus(receiverId, isTyping);
                      firebaseService.markMessagesAsSeen(receiverId);
                      firebaseService.getLastMessage(receiverId);
                    },
                    decoration: InputDecoration(
                      hintText: AppStrings.typeAMessage,
                      border: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: _isTyping
                          ? null
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                IconButton(
                                  icon: SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: SvgPicture.asset(
                                      ImageAssets.cameraIcon,
                                    ),
                                  ),
                                  onPressed: () {},
                                ),
                                IconButton(
                                  icon: SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: SvgPicture.asset(
                                      ImageAssets.attachmentIcon,
                                    ),
                                  ),
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return Stack(
                                          children: <Widget>[
                                            Positioned(
                                              bottom: 60,
                                              left: 0,
                                              right: 0,
                                              child: Dialog(
                                                shape:
                                                    const RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(20)),
                                                ),
                                                child: Container(
                                                  height: 220,
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  decoration:
                                                      const BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.all(
                                                            Radius.circular(
                                                                20)),
                                                  ),
                                                  child: Container(
                                                    height: 220,
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    decoration:
                                                        const BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  20)),
                                                    ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceEvenly,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          60,
                                                                      width: 60,
                                                                      decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                              50),
                                                                          color:
                                                                              AppColor.secondaryColor),
                                                                      // margin: const EdgeInsets.symmetric(horizontal: 1.0),
                                                                      child:
                                                                          IconButton(
                                                                        icon:
                                                                            const Icon(
                                                                          Icons
                                                                              .camera_alt,
                                                                          color:
                                                                              Colors.white,
                                                                          size:
                                                                              30,
                                                                        ),
                                                                        onPressed:
                                                                            () {},
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      AppStrings
                                                                          .camera,
                                                                      style: getMediumStyle(
                                                                          color:
                                                                              Colors.black),
                                                                    )
                                                                  ],
                                                                ),
                                                                Column(
                                                                  //crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          60,
                                                                      width: 60,
                                                                      decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                              50),
                                                                          color:
                                                                              AppColor.secondaryColor),
                                                                      margin: const EdgeInsets
                                                                          .symmetric(
                                                                          horizontal:
                                                                              1.0),
                                                                      child: IconButton(
                                                                          icon: const Icon(
                                                                            Icons.mic,
                                                                            color:
                                                                                Colors.white,
                                                                            size:
                                                                                30,
                                                                          ),
                                                                          onPressed: () {}),
                                                                    ),
                                                                    Text(
                                                                      AppStrings
                                                                          .record,
                                                                      style: getMediumStyle(
                                                                          color:
                                                                              Colors.black),
                                                                    )
                                                                  ],
                                                                ),
                                                                Column(
                                                                  //crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          60,
                                                                      width: 60,
                                                                      decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                              50),
                                                                          color:
                                                                              AppColor.secondaryColor),
                                                                      margin: const EdgeInsets
                                                                          .symmetric(
                                                                          horizontal:
                                                                              1.0),
                                                                      child: IconButton(
                                                                          icon: const Icon(
                                                                            Icons.person,
                                                                            color:
                                                                                Colors.white,
                                                                            size:
                                                                                30,
                                                                          ),
                                                                          onPressed: () {}),
                                                                    ),
                                                                    Text(
                                                                      AppStrings
                                                                          .contact,
                                                                      style: getMediumStyle(
                                                                          color:
                                                                              Colors.black),
                                                                    )
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceEvenly,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          60,
                                                                      width: 60,
                                                                      decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                              50),
                                                                          color:
                                                                              AppColor.secondaryColor),
                                                                      // margin: const EdgeInsets.symmetric(horizontal: 1.0),
                                                                      child:
                                                                          IconButton(
                                                                        icon:
                                                                            const Icon(
                                                                          Icons
                                                                              .image_outlined,
                                                                          color:
                                                                              Colors.white,
                                                                          size:
                                                                              30,
                                                                        ),
                                                                        onPressed:
                                                                            () {},
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      AppStrings
                                                                          .gallery,
                                                                      style: getMediumStyle(
                                                                          color:
                                                                              Colors.black),
                                                                    )
                                                                  ],
                                                                ),
                                                                Column(
                                                                  //crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          60,
                                                                      width: 60,
                                                                      decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                              50),
                                                                          color:
                                                                              AppColor.secondaryColor),
                                                                      margin: const EdgeInsets
                                                                          .symmetric(
                                                                          horizontal:
                                                                              1.0),
                                                                      child: IconButton(
                                                                          icon: const Icon(
                                                                            Icons.location_on,
                                                                            color:
                                                                                Colors.white,
                                                                            size:
                                                                                30,
                                                                          ),
                                                                          onPressed: () {}),
                                                                    ),
                                                                    Text(
                                                                      AppStrings
                                                                          .myLocation,
                                                                      style: getMediumStyle(
                                                                          color:
                                                                              Colors.black),
                                                                    )
                                                                  ],
                                                                ),
                                                                Column(
                                                                  //crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          60,
                                                                      width: 60,
                                                                      decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                              50),
                                                                          color:
                                                                              AppColor.secondaryColor),
                                                                      margin: const EdgeInsets
                                                                          .symmetric(
                                                                          horizontal:
                                                                              1.0),
                                                                      child: IconButton(
                                                                          icon: const Icon(
                                                                            Icons.file_copy,
                                                                            color:
                                                                                Colors.white,
                                                                            size:
                                                                                30,
                                                                          ),
                                                                          onPressed: () {}),
                                                                    ),
                                                                    Text(
                                                                      AppStrings
                                                                          .documents,
                                                                      style: getMediumStyle(
                                                                          color:
                                                                              Colors.black),
                                                                    )
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: AppColor.secondaryColor),
              margin: const EdgeInsets.symmetric(horizontal: 1.0),
              child: IconButton(
                  icon: SvgPicture.asset(
                    ImageAssets.sendMessageIcon,
                  ),
                  onPressed: () async {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    String? senderName =
                        prefs.getString(PreferencesString.displayName);
                    String? senderImage =
                        prefs.getString(PreferencesString.profilePic);

                    final message = _messageController.text;
                    if (message.isNotEmpty) {
                      firebaseService.sendMessage(receiverId, message);
                      _messageController.clear();
                      typingService.setTypingStatus(receiverId, false);
                    }

                    notificationService.sendNotificationUsingApi(
                      token: fcmToken,
                      body: AppStrings.messageText,
                      title: AppStrings.messageNotification,
                      data: {
                        'type': 'message',
                        "senderImage": senderImage,
                        "senderName": senderName,
                      },
                    );

                    // Scroll to the bottom when a new message is sent
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (_scrollController.hasClients) {
                        _scrollController
                            .jumpTo(_scrollController.position.maxScrollExtent);
                      }
                    });
                  }),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _filterMessagesByTime(
      List<Map<String, dynamic>> messages, DateTime startTime) {
    return messages.where((message) {
      final timestamp = _parseDateTime(message['timestamp']);
      return timestamp.isAfter(startTime);
    }).toList();
  }

  DateTime _parseDateTime(String isoString) {
    return DateTime.parse(isoString);
  }

  String formatTimestamp(String isoString) {
    final dateTime = _parseDateTime(isoString);
    return "${dateTime.hour}:${dateTime.minute} ${dateTime.day}/${dateTime.month}/${dateTime.year}";
  }
}
