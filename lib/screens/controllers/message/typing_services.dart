import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TypingService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  Future<void> setTypingStatus(String receiverId, bool isTyping) async {
    final senderId = FirebaseAuth.instance.currentUser!.uid;
    await _db.child('typing/$senderId/$receiverId').set(isTyping);
  }

  Stream<bool> getTypingStatus(String receiverId) {
    final senderId = FirebaseAuth.instance.currentUser!.uid;
    return _db.child('typing/$receiverId/$senderId').onValue.map((event) => event.snapshot.value as bool? ?? false);
  }
}


