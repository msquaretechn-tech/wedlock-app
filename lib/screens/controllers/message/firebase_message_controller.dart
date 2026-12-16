import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/screens/controllers/message/message_firebase_services.dart';
import 'package:wedlock_application/screens/controllers/message/typing_services.dart';

class MessageController extends GetxController {
  final FirebaseService firebaseService = FirebaseService();
  final TypingService typingService = TypingService();
  RxList<Map<dynamic, dynamic>> messages = <Map<dynamic, dynamic>>[].obs;
  RxMap<String, int> unseenCount = <String, int>{}.obs;
  RxBool isTyping = false.obs;
  RxMap<String, Map<String, dynamic>> lastMessages = <String, Map<String, dynamic>>{}.obs;

  var searchTerm = ''.obs;
  TextEditingController searchController = TextEditingController();

  void onSearchChanged(String search) {
    searchTerm.value = search;
  }


  void loadMessages(String receiverId) {
    firebaseService.getMessages(receiverId).listen((msgs) {
      messages.assignAll(msgs);
    });
  }

  void loadUnseenMessages(String receiverId) {
    firebaseService.countUnseenMessages(receiverId).then((count) {
      unseenCount[receiverId] = count;
    });
  }

  void updateTypingStatus(bool isTyping) {
    this.isTyping.value = isTyping;
  }

  void loadLastMessage(String receiverId) {
    firebaseService.getLastMessage(receiverId).then((lastMsg) {
      lastMessages[receiverId] = lastMsg!;
    });
  }
}
