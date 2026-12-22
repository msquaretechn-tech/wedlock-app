import 'dart:async';
import 'dart:convert';
import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wedlock_application/screens/controllers/connectionController.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import '../../main.dart';
import '../controllers/auth_controller.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../app/app_size_config.dart';
import '../controllers/call_controller.dart';
import '../controllers/my_details_controller.dart';
import '../controllers/firebase_userstatus_services.dart';
import '../controllers/socket/socket_controller.dart';
import '../../../resources/widgets/wedlock_bottom_nav.dart';
import '../../../resources/colors/wedlock_palette.dart';
import '../../../resources/routes/routes_name.dart';
import '../controllers/userType_Controller.dart';
import 'constants.dart';
import 'services/web_call_listener.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> with WidgetsBindingObserver {
  int _currentIndex = 0;
  final PageController pageController = PageController();
  late AuthController _authController;

  final UserStatusService _firebaseService = UserStatusService();
  late String _userId;
  late String userId;

  late String _userName;

  String _status = '';

  int notificationCount = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _userId = FirebaseAuth.instance.currentUser!.uid;
    _updateStatus(true);
    _authController = Get.put(AuthController());
    _loadAndInitZego();
    // Calls from the website ring through Firebase calls/{uid}, not Zego
    // invitations, so listen there as well (see WebCallListener).
    WebCallListener.instance.start(_userId);
    // configureFirebaseMessaging();

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  }

  Future<void> _loadAndInitZego() async {
    await loadUserId();
    await _ensureDisplayNameSaved();
    await loadUserName();
    await initZego();
  }

  /// Zego takes the name shown on calls from initZego(), which runs as soon
  /// as this screen opens. After a fresh login the name isn't saved yet (it
  /// is removed on logout), so fetch the profile first or calls show "Unknown".
  Future<void> _ensureDisplayNameSaved() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(PreferencesString.displayName) ?? '';
    if (saved.trim().isNotEmpty) return;
    try {
      await Get.put(MyDetailsController()).fetchMyDetails();
    } catch (e) {
      debugPrint('Could not load display name for calls: $e');
    }
  }

  Future<void> loadUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString(PreferencesString.displayName) ?? "Unknown";
    });
  }

  Future<void> loadUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getString(PreferencesString.userId) ?? "Unknown";
      print("user id is $userId");
    });
  }

  /*Future<void> configureFirebaseMessaging() async {
    final String userId = FirebaseAuth.instance.currentUser!.uid;
    DatabaseReference notificationCountRef = FirebaseDatabase.instance
        .ref()
        .child('users')
        .child(userId)
        .child('notificationCount');
    DatabaseReference notificationsRef = FirebaseDatabase.instance
        .ref()
        .child('users')
        .child(userId)
        .child('notifications');

    // Helper function to increment the notification count
    Future<void> incrementNotificationCount() async {
      final snapshot = await notificationCountRef.get();
      final currentCount = (snapshot.value as int?) ?? 0;
      final updatedCount = currentCount + 1;

      await notificationCountRef
          .set(updatedCount)
          .then((_) {})
          .catchError((error) {});
    }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      final ConnectionController connectionController = Get.put(ConnectionController());
      connectionController.getConnectionStatus(message.data['senderId']);
      connectionController.connectionType;

      final notificationId = DateTime.now().millisecondsSinceEpoch.toString();
      if(message.data['type'] == "connection received"){

        await notificationsRef.child(notificationId).set({
          'id': notificationId,
          'title': message.notification?.title ?? 'No Title',
          'body': message.notification?.body ?? 'No Body',
          'type': message.data['type'] ?? "none",
          'senderId': message.data['senderId'] ?? "none",
          'receiverId': message.data['receiverId'] ?? "none",
          'senderImage': message.data['senderImage'] ?? "none",
          'senderFCM': message.data['senderFCM'] ?? "none",
          'receiverFCM': message.data['receiverFCM'] ?? "none",
          'senderName': message.data['senderName'] ?? "Unknown",
          'timestamp': DateTime.now().toIso8601String(),
        });

      }

      // Increment the notification count
      await incrementNotificationCount();
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      final ConnectionController connectionController = Get.put(ConnectionController());
      connectionController.getConnectionStatus(message.data['senderId']);
      connectionController.connectionType;

      final notificationId = DateTime.now().millisecondsSinceEpoch.toString();
      if(message.data['type'] == "connection received"){

        await notificationsRef.child(notificationId).set({
          'id': notificationId,
          'title': message.notification?.title ?? 'No Title',
          'body': message.notification?.body ?? 'No Body',
          'type': message.data['type'] ?? "none",
          'senderId': message.data['senderId'] ?? "none",
          'receiverId': message.data['receiverId'] ?? "none",
          'senderImage': message.data['senderImage'] ?? "none",
          'senderFCM': message.data['senderFCM'] ?? "none",
          'receiverFCM': message.data['receiverFCM'] ?? "none",
          'senderName': message.data['senderName'] ?? "Unknown",
          'timestamp': DateTime.now().toIso8601String(),
        });

      }

      // Increment the notification count
      await incrementNotificationCount();
    });

    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) async {
      if (message != null) {
        final ConnectionController connectionController = Get.put(ConnectionController());
        connectionController.getConnectionStatus(message.data['senderId']);
        connectionController.connectionType;

        final notificationId = DateTime.now().millisecondsSinceEpoch.toString();
        if(message.data['type'] == "connection received"){

          await notificationsRef.child(notificationId).set({
            'id': notificationId,
            'title': message.notification?.title ?? 'No Title',
            'body': message.notification?.body ?? 'No Body',
            'type': message.data['type'] ?? "none",
            'senderId': message.data['senderId'] ?? "none",
            'receiverId': message.data['receiverId'] ?? "none",
            'senderImage': message.data['senderImage'] ?? "none",
            'senderFCM': message.data['senderFCM'] ?? "none",
            'receiverFCM': message.data['receiverFCM'] ?? "none",
            'senderName': message.data['senderName'] ?? "Unknown",
            'timestamp': DateTime.now().toIso8601String(),
          });

        }


        // Increment the notification count
        await incrementNotificationCount();
      }
    });
  }*/

  Future<void> initZego() async {

    print("========== STEP 1 : initZego() called ==========");

    final UserTypeController userTypeController = Get.put(UserTypeController());
    final CallController callController = Get.put(CallController());

    userTypeController.loadUserType();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userType = await prefs.getString("userType") ?? "Standard";
    String _userName =
        await prefs.getString(PreferencesString.displayName) ?? "Unknown";
    String _profilePic =
        await prefs.getString(PreferencesString.profilePic) ?? "Unknown";

    DateTime? callStartTime;
    Timer? callTimer;
    String? callerId;
    String? callieId;
    int? previousDuration;
    String? senderImage;
    String formatDuration(Duration duration) {
      String twoDigits(int n) => n.toString().padLeft(2, '0');
      String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
      String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
      return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
    }

    await ZegoUIKitPrebuiltCallInvitationService().init(
      appID: AppStrings.zegoAppId,
      appSign: AppStrings.zegoAppSign,
      userID: _userId,
      userName: _userName,
      config: ZegoCallInvitationConfig(
        canInvitingInCalling: true,
        endCallWhenInitiatorLeave: true,
        onlyInitiatorCanInvite: true,
        permissions: [],
      ),
      events: ZegoUIKitPrebuiltCallEvents(
        onCallEnd: (ZegoCallEndEvent event, VoidCallback defaultAction) async {
          if (callStartTime != null) {
            final callDuration = DateTime.now()
                .difference(callStartTime!)
                .inSeconds;

            int previousCallDuration =
                await prefs.getInt("totalCallDuration") ?? 0;

            int updatedDuration = previousCallDuration! + callDuration;

            if (callerId == _userId) {
              callController.updateCallDuration(callieId!, updatedDuration);
              print("Call duration updated for the caller.");
            }

            await prefs.setInt("totalCallDuration", updatedDuration);

            callStartTime = null;
            callTimer?.cancel();
          }
          defaultAction();
        },
        user: ZegoCallUserEvents(
          onEnter: (user) {
            callStartTime = DateTime.now();
            callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
              // Optionally, update UI or log the ongoing duration here
            });
          },
        ),
      ),
      uiConfig: ZegoCallInvitationUIConfig(
        inviter: ZegoCallInvitationInviterUIConfig(
          backgroundBuilder:
              (BuildContext context, Size size, ZegoCallingBuilderInfo info) {
                return Container(
                  width: size.width,
                  height: size.height,
                  decoration: const BoxDecoration(
                    color: AppColor.secondaryColor,
                  ),
                );
              },
          showAvatar: true,
          showCentralName: true,
          showCallingText: true,
          spacingBetweenAvatarAndName: 10.0,
          spacingBetweenNameAndCallingText: 20,
          cancelButton: ZegoCallButtonUIConfig(
            visible: true,
            icon: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.red,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 1.0),
              child: Center(
                child: SizedBox(
                  height: 25,
                  width: 25,
                  child: SvgPicture.asset(
                    'assets/images/icon_call.svg',
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            textStyle: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        invitee: ZegoCallInvitationInviteeUIConfig(
          backgroundBuilder:
              (BuildContext context, Size size, ZegoCallingBuilderInfo info) {
                return Container(
                  width: size.width,
                  height: size.height,
                  decoration: const BoxDecoration(
                    color: AppColor.secondaryColor,
                  ),
                );
              },
          showAvatar: true,
          showCentralName: true,
          showCallingText: true,
          spacingBetweenAvatarAndName: 8.0,
          spacingBetweenNameAndCallingText: 4.0,
          declineButton: ZegoCallButtonUIConfig(
            visible: true,
            icon: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.red,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 1.0),
              child: Center(
                child: SizedBox(
                  height: 25,
                  width: 25,
                  child: SvgPicture.asset(
                    ImageAssets.iconCall,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            textStyle: const TextStyle(
              color: AppColor.secondaryColor,
              fontSize: 1,
            ),
          ),
          acceptButton: ZegoCallButtonUIConfig(
            visible: true,
            icon: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.green,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 1.0),
              child: Center(
                child: SizedBox(
                  height: 25,
                  width: 25,
                  child: SvgPicture.asset(
                    ImageAssets.iconCall,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            textStyle: const TextStyle(
              color: AppColor.secondaryColor,
              fontSize: 1,
            ),
          ),
        ),
      ),
      plugins: [ZegoUIKitSignalingPlugin()],
      invitationEvents: ZegoUIKitPrebuiltCallInvitationEvents(
        onIncomingCallReceived: (callID, caller, callType, callees, customData) {
          debugPrint("📥 [INCOMING CALL RECEIVED] From: ${caller.id} (${caller.name}) CallID: $callID");
        },
        onIncomingCallCanceled: (callID, caller, customData) {
          debugPrint("❌ [INCOMING CALL CANCELED] From: ${caller.id}");
        },
        onIncomingCallTimeout: (callID, caller) {
          debugPrint("⏰ [INCOMING CALL TIMEOUT] From: ${caller.id}");
        },
        // Outgoing calls also ring the website through Firebase calls/
        // (WebCallListener). These only clear those entries; Zego is untouched.
        onOutgoingCallAccepted: (callID, callee) {
          WebCallListener.instance.onZegoOutgoingAccepted();
        },
        onOutgoingCallCancelButtonPressed: () {
          WebCallListener.instance.onZegoOutgoingCancelled();
        },
        onOutgoingCallDeclined: (callID, callee, customData) {
          WebCallListener.instance.onZegoOutgoingDeclined();
        },
      ),
      requireConfig: (ZegoCallInvitationData data) {
        Map<String, dynamic> customDataMap = {};
        try {
          if (data.customData != null && data.customData!.isNotEmpty) {
            customDataMap = jsonDecode(data.customData!) as Map<String, dynamic>;
          }
        } catch (e) {
          debugPrint("⚠️ customData JSON decode warning: $e");
        }

        final calleeImage =
            customDataMap['calleeImage'] ?? '';
        final callerImage = customDataMap['callerImage'] ?? '';

        callerId = data.inviter?.id;
        callieId = data.invitees.map((invitee) => invitee.id).toList().first;

        var config = (data.invitees.length > 1)
            ? ZegoCallType.videoCall == data.type
                  ? ZegoUIKitPrebuiltCallConfig.groupVideoCall()
                  : ZegoUIKitPrebuiltCallConfig.groupVoiceCall()
            : ZegoCallType.videoCall == data.type
            ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
            : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();

        int totalCallDuration = 0;

        config.duration.isVisible = true;

        config.duration.onDurationUpdate = (Duration duration) async {
          SharedPreferences prefs = await SharedPreferences.getInstance();

          int maxDurationInSeconds;

          if (userType == 'Exclusive') {
            maxDurationInSeconds = (20 * 60);
          } else if (userType == 'Premium') {
            maxDurationInSeconds = (15 * 60);
          } else {
            maxDurationInSeconds = (1 * 60);
          }
          int previousCallDuration = prefs.getInt("totalCallDuration") ?? 0;

          totalCallDuration = duration.inSeconds;

          if (duration.inSeconds + previousCallDuration >=
              maxDurationInSeconds) {
            ZegoUIKitPrebuiltCallController()
                .hangUp(navigatorKey.currentState!.context)
                .then((_) async {});
          }
        };

        config.audioVideoView = ZegoPrebuiltAudioVideoViewConfig(
          /* backgroundBuilder: (BuildContext context, Size size,
                ZegoUIKitUser? user, Map extraInfo) {
              if (user == null) return const SizedBox();

              final isCaller = user.id == _userId; // Adjust to match logic
              final profilePic = isCaller ? calleeImage : callerImage;

              return ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                child: Image.network(
                  profilePic,
                  fit: BoxFit.cover,
                  width: size.width,
                  height: size.height,
                ),
              );
            },*/
        );

        /* config.avatarBuilder = (BuildContext context, Size size, ZegoUIKitUser? user, Map extraInfo) {
            if (user == null) return const SizedBox();

            final isCaller = user.id == callerId;

            String senderImage = callerImage;
            String receiverImage = calleeImage;

            final profilePic = isCaller ? senderImage : receiverImage;

            return Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(profilePic),
                ),
              ),
            );
          };*/

        return config;
      },
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      _updateStatus(true);
    } else {
      _updateStatus(false);
    }
  }

  Future<void> _updateStatus(bool status) async {
    await _firebaseService.updateUserStatus(_userId, status);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _updateStatus(false);
    pageController.dispose();
    super.dispose();
  }

  /// Switch the bottom-nav tab from any screen inside the PageView.
  /// 0 Discover · 1 Connections · 2 Messages · 3 Profile · 4 Plans.
  static void goToTab(BuildContext context, int index) {
    context.findAncestorStateOfType<MainScreenState>()?.animateToPage(index);
  }

  /// Header avatar tap: switch to the Profile tab (index 3). Outside the
  /// main tabs (no MainScreen above), fall back to the profile page route.
  static void openProfile(BuildContext context) {
    final MainScreenState? main =
        context.findAncestorStateOfType<MainScreenState>();
    if (main != null) {
      main.animateToPage(3);
    } else {
      Get.toNamed(RouteName.myProfileScreen);
    }
  }

  void animateToPage(int page) {
    pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.decelerate,
    );
  }

  Future<bool?> _showExitConfirmationDialog() {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('Close app'),
        content: const Text('Are you sure you want to close?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColor.whiteColor,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    AppSizes().init(context);

    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();
    final SocketController socketController = Get.put(SocketController());

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        // A text field on another tab may still have focus: close the keyboard.
        FocusManager.instance.primaryFocus?.unfocus();
        if (_currentIndex != 0) {
          animateToPage(0);
          setState(() {
            _currentIndex = 0;
          });
          return;
        }
        final shouldClose = await _showExitConfirmationDialog();
        if (shouldClose == true) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColor.secondaryColor,
        body: SafeArea(
          bottom: false,
          child: PageView(
            onPageChanged: (value) {
              // Don't carry an open keyboard over to the new tab.
              FocusManager.instance.primaryFocus?.unfocus();
              setState(() {
                _currentIndex = value;
              });
            },
            controller: pageController,
            children: screens,
          ),
        ),
        // Plan colour: purple for Exclusive, blue for every other plan —
        // same rule as the Profile screen's editIconColor.
        bottomNavigationBar: Obx(() {
          final bool exclusive =
              userTypeController.userType.value == "Exclusive";
          return WedlockBottomNav(
            current: WedlockTab.values[_currentIndex.clamp(0, 4)],
            accent: exclusive ? AppColor.primaryColor : AppColor.secondaryColor,
            pill: exclusive ? WedlockPalette.navPill : WedlockPalette.blue50,
            onSelect: (WedlockTab tab) {
              final int idx = WedlockTab.values.indexOf(tab);
              animateToPage(idx);
              setState(() {
                _currentIndex = idx;
              });
            },
          );
        }),
      ),
    );
  }
}
