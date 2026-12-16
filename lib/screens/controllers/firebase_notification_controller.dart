import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class FirebaseNotificationController extends GetxController {
  var notificationCount = 0.obs;
  var notifications = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotificationCount();
    fetchNotifications();
  }

  Future<void> fetchNotificationCount() async {
    final String userId = FirebaseAuth.instance.currentUser!.uid;
    DatabaseReference notificationCountRef = FirebaseDatabase.instance
        .ref()
        .child('users')
        .child(userId)
        .child('notificationCount');

    notificationCountRef.onValue.listen((event) {
      final data = event.snapshot.value;
      notificationCount.value = data != null ? (data as int?) ?? 0 : 0;
    });
  }

  Future<void> fetchNotifications() async {
    final String userId = FirebaseAuth.instance.currentUser!.uid;
    DatabaseReference notificationsRef = FirebaseDatabase.instance
        .ref()
        .child('users')
        .child(userId)
        .child('notifications');

    notificationsRef.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data != null) {
        notifications.value = data.values.toList();
      } else {
        notifications.clear();
      }
    });
  }

  Future<void> clearNotificationCount() async {
    final String userId = FirebaseAuth.instance.currentUser!.uid;
    DatabaseReference notificationCountRef = FirebaseDatabase.instance
        .ref()
        .child('users')
        .child(userId)
        .child('notificationCount');

    await notificationCountRef.set(0);
    notificationCount.value = 0; // Reset the observable count
  }
}




