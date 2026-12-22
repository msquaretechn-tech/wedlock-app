import 'dart:async';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

import '../../../resources/strings/app_strings.dart';
import 'web_call_screens.dart';

/// Bridges calls between the app and the website.
///
/// The website does not use Zego call invitations. It rings by writing to
/// Firebase `calls/{receiverUid}` and moving `status` through
/// pending → accepted / rejected → ended, then both sides join the Zego room
/// `roomId` (`${callerUid}_${receiverUid}`).
///
/// App-to-app calls are NOT changed: they still ring through Zego invitations
/// (MainScreen.initZego). This class only adds:
///  * incoming: rings when the website writes `calls/{myUid}`;
///  * outgoing: when the app calls, it also writes the same `calls/` entries
///    (marked `source: "app"`) so a website user rings too. Other app users
///    ignore entries marked "app" — they already ring through Zego.
/// Zego is only touched when the website answers or declines.
/// Works while the app is running; a closed app is not woken up.
class WebCallListener {
  WebCallListener._();
  static final WebCallListener instance = WebCallListener._();

  /// Ignore `pending` entries older than this (left over from a crash, etc).
  static const Duration _maxRingAge = Duration(seconds: 70);
  static const Duration _ringTimeout = Duration(seconds: 60);
  static const String _sourceApp = 'app';

  StreamSubscription<DatabaseEvent>? _sub;
  String? _myUid;

  /// The call currently ringing or in progress, if any.
  WebCallData? _active;
  bool _inRoom = false;

  /// True while this app is calling out and nobody has answered yet.
  bool _outgoing = false;

  /// Whether Zego's own "Calling…" screen is showing for the outgoing call.
  bool _zegoRinging = false;
  Timer? _ringTimer;

  bool get isBusy => _active != null;

  DatabaseReference _ref(String uid) => FirebaseDatabase.instance.ref('calls/$uid');

  void start(String myUid) {
    if (_myUid == myUid && _sub != null) return;
    stop();
    _myUid = myUid;
    _sub = _ref(myUid).onValue.listen(
          _onChange,
          onError: (e) => debugPrint('[WebCall] listen error: $e'),
        );
    debugPrint('[WebCall] listening on calls/$myUid');
  }

  Future<void> stop() async {
    // Clear state before awaiting: start() calls stop() without awaiting it,
    // so anything cleared after the await would wipe the new listener's state.
    final old = _sub;
    _sub = null;
    _myUid = null;
    _active = null;
    _inRoom = false;
    _outgoing = false;
    _ringTimer?.cancel();
    await old?.cancel();
  }

  // ---------------------------------------------------------------------------
  // Changes on calls/{myUid}
  // ---------------------------------------------------------------------------

  Future<void> _onChange(DatabaseEvent event) async {
    final me = _myUid;
    final raw = event.snapshot.value;
    debugPrint('[WebCall] event: ${raw is Map ? raw['status'] : 'empty'}');
    if (me == null) return;

    if (raw is! Map) {
      // Node removed: the website cleans up after ending / declining.
      if (_outgoing) {
        _endOutgoing(null);
      } else {
        _closeIfRinging();
      }
      return;
    }
    final data = WebCallData.fromMap(Map<String, dynamic>.from(raw), me);
    debugPrint('[WebCall] calls/$me status=${data.status} from=${data.from}');

    switch (data.status) {
      case 'pending':
        if (data.isOutgoing || data.from == me || data.from.isEmpty) return;
        // Another app user is calling: Zego already rings for that.
        if (data.source == _sourceApp) return;
        if (data.timestamp != null &&
            DateTime.now().difference(data.timestamp!) > _maxRingAge) {
          debugPrint('[WebCall] ignoring stale pending call');
          return;
        }
        if (isBusy) {
          // Already ringing or in a call: tell the website "declined".
          if (_active?.roomId != data.roomId) await _setStatus(data, 'rejected');
          return;
        }
        _active = data;
        await _fillCallerDetails(data);
        if (_active?.roomId != data.roomId) return; // cancelled meanwhile
        Get.to(() => WebIncomingCallScreen(call: data));
        break;
      case 'accepted':
        if (_outgoing && _active?.roomId == data.roomId) {
          await _outgoingAcceptedByWeb();
        }
        break;
      case 'rejected':
      case 'ended':
        if (_outgoing) {
          _endOutgoing(null, declined: data.status == 'rejected');
          return;
        }
        _closeIfRinging();
        if (_inRoom && _active?.roomId == data.roomId) {
          // Remote side ended; leaving the room is handled by the call page.
          WebCallPage.endFromRemote();
        }
        break;
    }
  }

  // ---------------------------------------------------------------------------
  // Incoming (website → app)
  // ---------------------------------------------------------------------------

  /// The website may send a placeholder name ("Unknown") and the receiver's
  /// own photo, so look up the caller in `users/{uid}` instead.
  Future<void> _fillCallerDetails(WebCallData data) async {
    try {
      final snap = await FirebaseDatabase.instance.ref('users/${data.from}').get();
      if (snap.value is Map) {
        final u = Map<String, dynamic>.from(snap.value as Map);
        final name = [u['displayName'], u['firstName']]
            .map((e) => (e ?? '').toString().trim())
            .firstWhere((e) => e.isNotEmpty, orElse: () => '');
        if (name.isNotEmpty) data.callerName = name;
        final pic = (u['profilePic'] ?? '').toString();
        if (pic.isNotEmpty) data.callerImage = pic;
      }
    } catch (e) {
      debugPrint('[WebCall] caller lookup failed: $e');
    }
  }

  void _closeIfRinging() {
    if (_active != null && !_inRoom && !_outgoing) {
      _active = null;
      WebIncomingCallScreen.dismiss();
    }
  }

  Future<void> accept(WebCallData data) async {
    await _setStatus(data, 'accepted');
    _inRoom = true;
    Get.off(() => WebCallPage(call: data, myUid: _myUid ?? ''));
  }

  Future<void> decline(WebCallData data) async {
    _active = null;
    await _setStatus(data, 'rejected');
    await _remove(data);
  }

  /// Called when this side leaves the Zego room.
  Future<void> finished(WebCallData data) async {
    _active = null;
    _inRoom = false;
    await _setStatus(data, 'ended');
    await _remove(data);
  }

  // ---------------------------------------------------------------------------
  // Outgoing (app → website)
  // ---------------------------------------------------------------------------

  /// Call this right after the Zego invitation was sent. It never throws and
  /// never touches the Zego invitation unless the website answers.
  ///
  /// [zegoRinging]: whether Zego's own "Calling…" screen is showing (the Zego
  /// send succeeded). If not, a simple calling screen is shown instead.
  Future<void> startOutgoing({
    required String receiverUid,
    required String receiverName,
    required bool isVideo,
    required bool zegoRinging,
  }) async {
    try {
      final me = _myUid;
      if (me == null || receiverUid.isEmpty || receiverUid == me) return;
      if (isBusy) {
        debugPrint('[WebCall] busy, not ringing the website');
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      final myName = (prefs.getString(PreferencesString.displayName) ?? '').trim();
      final myPic = prefs.getString(PreferencesString.profilePic) ?? '';
      final roomId = '${me}_$receiverUid';

      final call = WebCallData(
        from: me,
        to: receiverUid,
        otherUid: receiverUid,
        roomId: roomId,
        isVideo: isVideo,
        status: 'pending',
        isOutgoing: true,
        source: _sourceApp,
        callerName: receiverName,
        callerImage: '',
      );
      _active = call;
      _outgoing = true;
      _inRoom = false;
      _zegoRinging = zegoRinging;

      final entry = {
        'from': me,
        'fromName': myName.isEmpty ? 'User' : myName,
        'to': receiverUid,
        'toName': receiverName,
        'roomId': roomId,
        'type': isVideo ? 'video' : 'voice',
        'status': 'pending',
        // The website shows this photo on its incoming screen.
        'receiverImg': myPic,
        'source': _sourceApp,
      };
      await _ref(receiverUid).set({...entry, 'timestamp': ServerValue.timestamp});
      await _ref(me).set({...entry, 'isOutgoing': true});
      debugPrint('[WebCall] outgoing: wrote calls/$receiverUid room=$roomId');

      _ringTimer?.cancel();
      _ringTimer = Timer(_ringTimeout, () {
        if (_outgoing && _active?.roomId == roomId) {
          debugPrint('[WebCall] outgoing: no answer');
          // Only stop the website ringing. Never cancel Zego here: an
          // app-to-app call may already be connected (Zego's own calling
          // screen has its own timeout).
          _endOutgoing('ended', keepZego: true);
        }
      });

      if (!zegoRinging) Get.to(() => WebOutgoingCallScreen(call: call));
    } catch (e) {
      debugPrint('[WebCall] outgoing setup failed: $e');
    }
  }

  /// The website user answered: stop Zego's ringing and join the room.
  Future<void> _outgoingAcceptedByWeb() async {
    final call = _active;
    if (call == null) return;
    debugPrint('[WebCall] outgoing: website accepted, joining ${call.roomId}');
    _ringTimer?.cancel();
    _outgoing = false;
    _inRoom = true;
    await _cancelZegoInvite(call);
    WebOutgoingCallScreen.dismiss();
    // Let Zego's calling page close before opening the call page.
    await Future.delayed(const Duration(milliseconds: 400));
    Get.to(() => WebCallPage(call: call, myUid: _myUid ?? ''));
  }

  /// Caller pressed cancel on the simple calling screen.
  void cancelOutgoing() => _endOutgoing('ended', cancelZego: true);

  /// Hooks for MainScreen's Zego events (app-to-app path). They only tidy up
  /// the `calls/` entries so a website tab stops ringing; Zego is untouched.
  void onZegoOutgoingAccepted() => _endOutgoing('ended');
  void onZegoOutgoingCancelled() => _endOutgoing('ended');
  void onZegoOutgoingDeclined() => _endOutgoing('ended');

  /// Finish an unanswered outgoing call. [status] null = the other side
  /// already wrote it. [cancelZego] stops Zego's own calling screen.
  Future<void> _endOutgoing(
    String? status, {
    bool cancelZego = false,
    bool declined = false,
    bool keepZego = false,
  }) async {
    if (!_outgoing) return;
    final call = _active;
    _ringTimer?.cancel();
    _outgoing = false;
    _active = null;
    if (call == null) return;
    debugPrint('[WebCall] outgoing ended (status=$status declined=$declined)');
    // The website declined / hung up: Zego would otherwise keep ringing.
    if (!keepZego && (cancelZego || status == null)) await _cancelZegoInvite(call);
    WebOutgoingCallScreen.dismiss();
    if (declined) Get.snackbar('Call declined', '', snackPosition: SnackPosition.BOTTOM);
    if (status != null) await _setStatus(call, status);
    await _remove(call);
  }

  Future<void> _cancelZegoInvite(WebCallData call) async {
    if (!_zegoRinging) return;
    _zegoRinging = false;
    try {
      await ZegoUIKitPrebuiltCallInvitationService().cancel(
        callees: [ZegoCallUser(call.otherUid, call.callerName)],
      );
    } catch (e) {
      debugPrint('[WebCall] zego cancel failed: $e');
    }
  }

  // ---------------------------------------------------------------------------

  Future<void> _setStatus(WebCallData data, String status) async {
    final me = _myUid;
    if (me == null) return;
    try {
      // Same as the website: update both people's entries.
      await _ref(me).update({'status': status});
      await _ref(data.otherUid).update({'status': status});
    } catch (e) {
      debugPrint('[WebCall] status $status failed: $e');
    }
  }

  Future<void> _remove(WebCallData data) async {
    final me = _myUid;
    try {
      if (me != null) await _ref(me).remove();
      await _ref(data.otherUid).remove();
    } catch (e) {
      debugPrint('[WebCall] cleanup failed: $e');
    }
  }
}

class WebCallData {
  WebCallData({
    required this.from,
    required this.to,
    required this.otherUid,
    required this.roomId,
    required this.isVideo,
    required this.status,
    required this.isOutgoing,
    required this.source,
    required this.callerName,
    required this.callerImage,
    this.timestamp,
  });

  final String from;
  final String to;

  /// The other person in the call (caller for incoming, callee for outgoing).
  final String otherUid;
  final String roomId;
  final bool isVideo;
  final String status;
  final bool isOutgoing;
  final String source;
  final DateTime? timestamp;

  /// Name / photo of the other person.
  String callerName;
  String callerImage;

  factory WebCallData.fromMap(Map<String, dynamic> m, String myUid) {
    final ts = m['timestamp'];
    final from = (m['from'] ?? '').toString();
    final to = (m['to'] ?? '').toString();
    final fromName = (m['fromName'] ?? '').toString();
    return WebCallData(
      from: from,
      to: to,
      otherUid: from == myUid ? to : from,
      roomId: (m['roomId'] ?? '').toString(),
      isVideo: (m['type'] ?? 'video').toString() == 'video',
      status: (m['status'] ?? '').toString(),
      isOutgoing: m['isOutgoing'] == true,
      source: (m['source'] ?? '').toString(),
      callerName: fromName == 'Unknown' ? '' : fromName,
      callerImage: '',
      timestamp: ts is int ? DateTime.fromMillisecondsSinceEpoch(ts) : null,
    );
  }
}
