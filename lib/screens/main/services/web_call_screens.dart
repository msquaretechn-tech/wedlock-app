import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import 'web_call_listener.dart';

/// Ringing screen for a call made from the website (see WebCallListener).
class WebIncomingCallScreen extends StatefulWidget {
  const WebIncomingCallScreen({super.key, required this.call});

  final WebCallData call;

  static _WebIncomingCallScreenState? _current;

  /// Close the ringing screen (caller cancelled or timed out).
  static void dismiss() => _current?._close();

  @override
  State<WebIncomingCallScreen> createState() => _WebIncomingCallScreenState();
}

class _WebIncomingCallScreenState extends State<WebIncomingCallScreen> {
  Timer? _buzz;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    WebIncomingCallScreen._current = this;
    // Simple ring: vibrate + system click every 1.5 s while ringing.
    _buzz = Timer.periodic(const Duration(milliseconds: 1500), (_) {
      HapticFeedback.vibrate();
      SystemSound.play(SystemSoundType.alert);
    });
  }

  @override
  void dispose() {
    _buzz?.cancel();
    if (WebIncomingCallScreen._current == this) WebIncomingCallScreen._current = null;
    super.dispose();
  }

  void _close() {
    if (_done || !mounted) return;
    _done = true;
    _buzz?.cancel();
    _pop(context);
  }

  Future<void> _decline() async {
    if (_done) return;
    _done = true;
    _buzz?.cancel();
    await WebCallListener.instance.decline(widget.call);
    if (mounted) _pop(context);
  }

  Future<void> _accept() async {
    if (_done) return;
    _done = true;
    _buzz?.cancel();
    await WebCallListener.instance.accept(widget.call);
  }

  @override
  Widget build(BuildContext context) {
    final call = widget.call;
    final name = call.callerName.isEmpty ? 'Wedlock user' : call.callerName;
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColor.secondaryColor,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 60),
              Text(
                call.isVideo ? 'Incoming video call' : 'Incoming voice call',
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 30),
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.white24,
                backgroundImage:
                    call.callerImage.isNotEmpty ? NetworkImage(call.callerImage) : null,
                child: call.callerImage.isEmpty
                    ? const Icon(Icons.person, size: 60, color: Colors.white)
                    : null,
              ),
              const SizedBox(height: 20),
              Text(
                name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 60),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _RoundButton(
                      color: Colors.red,
                      icon: Icons.call_end,
                      label: 'Decline',
                      onTap: _decline,
                    ),
                    _RoundButton(
                      color: Colors.green,
                      icon: call.isVideo ? Icons.videocam : Icons.call,
                      label: 'Accept',
                      onTap: _accept,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Calling…" screen for app → website calls, shown only when Zego's own
/// calling screen is not up (the Zego invitation could not be sent).
class WebOutgoingCallScreen extends StatefulWidget {
  const WebOutgoingCallScreen({super.key, required this.call});

  final WebCallData call;

  static _WebOutgoingCallScreenState? _current;

  static void dismiss() => _current?._close();

  @override
  State<WebOutgoingCallScreen> createState() => _WebOutgoingCallScreenState();
}

class _WebOutgoingCallScreenState extends State<WebOutgoingCallScreen> {
  bool _done = false;

  @override
  void initState() {
    super.initState();
    WebOutgoingCallScreen._current = this;
  }

  @override
  void dispose() {
    if (WebOutgoingCallScreen._current == this) WebOutgoingCallScreen._current = null;
    super.dispose();
  }

  void _close() {
    if (_done || !mounted) return;
    _done = true;
    _pop(context);
  }

  void _cancel() {
    if (_done) return;
    WebCallListener.instance.cancelOutgoing();
    _close();
  }

  @override
  Widget build(BuildContext context) {
    final call = widget.call;
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColor.secondaryColor,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 60),
              Text(
                call.isVideo ? 'Video calling…' : 'Calling…',
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 30),
              const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.white24,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 20),
              Text(
                call.callerName.isEmpty ? 'Wedlock user' : call.callerName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 60),
                child: _RoundButton(
                  color: Colors.red,
                  icon: Icons.call_end,
                  label: 'Cancel',
                  onTap: _cancel,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// PopScope(canPop: false) blocks maybePop(), so pop the route directly.
void _pop(BuildContext context) {
  final nav = Navigator.of(context);
  if (nav.canPop()) nav.pop();
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.color,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 68,
            width: 68,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 32),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}

/// Joins the same Zego room as the website (`roomId`), one-on-one.
class WebCallPage extends StatefulWidget {
  const WebCallPage({super.key, required this.call, required this.myUid});

  final WebCallData call;
  final String myUid;

  static _WebCallPageState? _current;

  /// The website ended the call: leave the room.
  static void endFromRemote() => _current?._hangUp();

  @override
  State<WebCallPage> createState() => _WebCallPageState();
}

class _WebCallPageState extends State<WebCallPage> {
  String? _myName;
  bool _ended = false;

  @override
  void initState() {
    super.initState();
    WebCallPage._current = this;
    _loadName();
  }

  Future<void> _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(PreferencesString.displayName) ?? '';
    if (mounted) setState(() => _myName = name.trim().isEmpty ? 'User' : name.trim());
  }

  @override
  void dispose() {
    if (WebCallPage._current == this) WebCallPage._current = null;
    if (!_ended) {
      _ended = true;
      WebCallListener.instance.finished(widget.call);
    }
    super.dispose();
  }

  void _hangUp() {
    if (_ended || !mounted) return;
    ZegoUIKitPrebuiltCallController().hangUp(context, showConfirmation: false);
  }

  @override
  Widget build(BuildContext context) {
    final name = _myName;
    if (name == null) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final uid = widget.myUid.isNotEmpty
        ? widget.myUid
        : (FirebaseAuth.instance.currentUser?.uid ?? '');
    final config = widget.call.isVideo
        ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
        : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();
    config.duration.isVisible = true;

    return ZegoUIKitPrebuiltCall(
      appID: AppStrings.zegoAppId,
      appSign: AppStrings.zegoAppSign,
      userID: uid,
      userName: name,
      callID: widget.call.roomId,
      config: config,
      events: ZegoUIKitPrebuiltCallEvents(
        onCallEnd: (ZegoCallEndEvent event, VoidCallback defaultAction) {
          if (!_ended) {
            _ended = true;
            WebCallListener.instance.finished(widget.call);
          }
          defaultAction();
        },
      ),
    );
  }
}
