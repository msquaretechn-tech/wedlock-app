import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/repository/call_repository.dart';

class CallController extends GetxController {
  final CallRepository _repository = CallRepository();

  var isLoading = false.obs;
  RxInt callDuration = 0.obs;

  var errorMessage = ''.obs;

  Future<void> getCallDuration(String callieId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      isLoading.value = true;
      var response = await _repository.getCallDuration(callieId);

      if (response['success'] == true) {
        callDuration.value = response['data']['totalCallDuration'];
        await prefs.setInt("totalCallDuration",callDuration.value);
      } else {
        errorMessage.value = response['message'] ?? 'Failed to fetch call duration';
        await prefs.setInt("totalCallDuration",0);
      }
    } catch (e) {
      errorMessage.value = 'An error occurred: $e';
      await prefs.setInt("totalCallDuration",0);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateCallDuration(String callieId, int totalCallDuration) async {
    isLoading.value = true;

    try {
      final response = await _repository.updateCallDuration({
        'callieId': callieId,
        'totalCallDuration': totalCallDuration,
      });

      if (response != null && response['success'] == true) {
      } else {
      }
    } catch (e) {
      print("Update duration error: $e");
    } finally {
      isLoading.value = false;
    }
  }

}





