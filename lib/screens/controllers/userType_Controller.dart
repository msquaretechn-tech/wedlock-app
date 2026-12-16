import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserTypeController extends GetxController {
  RxString userType = "".obs;
  RxString userId = "".obs;


  @override
  void onInit() {
    loadUserType();
    loadUserId();
    super.onInit();
  }

  Future<void> loadUserType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userType.value = prefs.getString('userType') ?? " ";
  }

  Future<void> loadUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId.value = prefs.getString('userId') ?? " ";
  }

}
