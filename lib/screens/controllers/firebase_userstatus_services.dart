import 'dart:ffi';

import 'package:firebase_database/firebase_database.dart';
import 'package:get/get.dart';

import 'auth_controller.dart';

class UserStatusService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  final AuthController authController =
  Get.put(AuthController());

  Future<void> updateUserStatus(String userId, bool status) async {
    try {
      await _database.child('users').child(userId).update({
        'isOnline': status,
        'last_updated': DateTime.now().toIso8601String(),
      });
      await authController.createAndUpdateFcmToken(status);
    } catch (e) {
      print('Error updating status: $e');
    }
  }

  DatabaseReference getUserStatus(String userId) {
    return _database.child('users').child(userId);
  }
}
