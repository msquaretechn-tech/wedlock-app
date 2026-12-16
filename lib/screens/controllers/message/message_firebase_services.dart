import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:wedlock_application/app/models/message/user_List_model.dart';

class FirebaseService {
  final FirebaseDatabase _db = FirebaseDatabase.instance;


  Future<void> sendMessage(String receiverId, String message) async {
    final senderId = FirebaseAuth.instance.currentUser!.uid;
    final timestamp = DateTime.now().toIso8601String();

    final newMessageRefFromSender = _db.ref('messages/$senderId/$receiverId').push();
    await newMessageRefFromSender.set({
      'text': message,
      'timestamp': timestamp,
      'seen': false,
      'senderId': senderId,
      'receiverId': receiverId,
    });

    final newMessageRefFromReceiver = _db.ref('messages/$receiverId/$senderId').push();
    await newMessageRefFromReceiver.set({
      'text': message,
      'timestamp': timestamp,
      'seen': false,
      'senderId': senderId,
      'receiverId': receiverId,
    });

  }

  Stream<List<Map<String, dynamic>>> getMessages(String receiverId) {
    final senderId = FirebaseAuth.instance.currentUser!.uid;
    return _db.ref('messages/$senderId/$receiverId')
        .orderByChild('timestamp')
        .onValue
        .map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) return [];
      return data.entries
          .map((e) => Map<String, dynamic>.from(e.value as Map<dynamic, dynamic>))
          .toList();
    });
  }

  Future<void> markMessagesAsSeen(String receiverId) async {
    final senderId = FirebaseAuth.instance.currentUser!.uid;
    final ref = _db.ref('messages/$receiverId/$senderId');
    final snapshot = await ref.get();
    if (snapshot.exists) {
      final messages = snapshot.value as Map<dynamic, dynamic>;
      for (var entry in messages.entries) {
        final messageKey = entry.key;
        final messageData = entry.value as Map<dynamic, dynamic>;
        if (!messageData['seen']) {
          await ref.child(messageKey).update({'seen': true});
        }
      }
    }
  }

  Future<int> countUnseenMessages(String receiverId) async {
    final senderId = FirebaseAuth.instance.currentUser!.uid;
    final ref = _db.ref('messages/$receiverId/$senderId');
    final snapshot = await ref.orderByChild('seen').equalTo(false).get();
    final data = snapshot.value as Map<dynamic, dynamic>?;
    return data?.length ?? 0;
  }

  Stream<List<String>> getUserIds() {
    return _db.ref('users').onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      return data?.keys.cast<String>().toList() ?? [];
    });
  }

  Stream<List<UserModel>> getAllUsers() {
    return FirebaseDatabase.instance.ref('users').onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) return [];

      return data.entries.map((entry) {
        final id = entry.key as String;  // Get the Firebase key
        final userMap = Map<String, dynamic>.from(entry.value);
        return UserModel.fromMap(id, userMap);  // Pass the id and the map to the factory
      }).toList();
    });
  }


  /*Future<Map<String, dynamic>?> getLastMessage(String receiverId) async {
    final senderId = FirebaseAuth.instance.currentUser!.uid;
    final ref = _db.ref('messages/$senderId/$receiverId').orderByChild('timestamp').limitToLast(1);

    final snapshot = await ref.get();
    if (snapshot.exists) {
      final data = snapshot.value as Map<dynamic, dynamic>;
      final lastEntry = data.entries.first;
      return lastEntry.value as Map<String, dynamic>;
    }
    return null;
  }*/

  Future<Map<String, dynamic>?> getLastMessage(String receiverId) async {
    final senderId = FirebaseAuth.instance.currentUser!.uid;
    final ref = _db.ref('messages/$senderId/$receiverId').orderByChild('timestamp').limitToLast(1);

    final snapshot = await ref.get();
    if (snapshot.exists) {
      // Assuming the value returned is a map of messages
      final data = snapshot.value as Map<dynamic, dynamic>;

      // Extracting the last message
      final lastEntry = data.entries.first;

      // Casting the last message to a Map<String, dynamic>
      return Map<String, dynamic>.from(lastEntry.value as Map);
    }
    return null;
  }

}

