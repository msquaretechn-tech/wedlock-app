import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wedlock_application/screens/controllers/socket/socket_services.dart';

class SocketController extends GetxController {
  final SocketService _socketService = SocketService();
  var notifications = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    initializeSocket();
  }

  void initializeSocket() async {
    final token = await getJwtToken();
    if (token != null && token.isNotEmpty) {
      _socketService.initializeSocket(token);

    } else {
      // Session token missing; skip socket initialization.
    }
  }

  Future<String?> getJwtToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }


  @override
  void onClose() {
    _socketService.disconnect();
    super.onClose();
  }
}
