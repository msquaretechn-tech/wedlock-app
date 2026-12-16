import 'package:get/get.dart';
import '../../app/repository/connectionRepository.dart';
import '../../screens/controllers/notification_controller.dart';
import '../../app/models/connection_status_model.dart';
import '../../app/models/filter_model.dart';
import '../../app/models/my_details_model.dart';
import '../../utils/utils.dart';

class ConnectionController extends GetxController {
  final _connectionRepository = ConnectionRepository();
  NotificationController notificationController = Get.put(NotificationController());

  var isLoading = false.obs;
  var notifications = <Map>[].obs;
  var connectionStatus = ''.obs;
  var connectionType = ''.obs;
  var errorMessage = ''.obs;
  var isLoadingMore = false.obs;
  var profiles = <Profiles>[].obs;
  var page = 1;
  var pageSize = 20;
  var userDetails = MyDetailsModel().obs;
  var totalProfilesCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
  }
  void addConnection(String connectionUserId) async {
    try {
      final response = await _connectionRepository.addConnection({"receiverId": connectionUserId});

      if (response['success'] == true) {

        Utils.snackBar('Success', response['message']);
      } else {
        Utils.snackBar('Error', 'We could not send that request. Try again.');
      }
    } catch (error) {
      Utils.snackBar('Error', "Error storing data");
    } finally {
      isLoading.value = false;
    }
  }

  void acceptConnection(String connectionUserId , String notificationId1) async {

    notificationController.deleteNotification(notificationId1).then((_) async{

      try {
        final response = await _connectionRepository.acceptConnection({"senderId": connectionUserId});

        if (response['success'] == true) {
          Utils.snackBar('Success', 'Connection accepted');
        } else {
          Utils.snackBar('Failed', 'Failed to accept connection');
        }
      } catch (error) {
        Utils.snackBar('Warning', 'Connection accepted');
      }

    });

  }

  void acceptConnectionFromProfile(String connectionUserId) async {
    try {
      final response = await _connectionRepository.acceptConnection({"senderId": connectionUserId});

      if (response['success'] == true) {

        Utils.snackBar('Success', 'Connection accepted');
      } else {
        Utils.snackBar('Error', 'Failed to accept connection');
      }
    } catch (error) {
      Utils.snackBar('Error', 'Error accepting connection');
    }
  }

  void rejectConnection(String connectionUserId , String notificationId) async {

    notificationController.deleteNotification(notificationId).then((_) async {

      try {
        final response = await _connectionRepository.rejectConnection({"senderId": connectionUserId});

        if (response['success'] == true) {
        } else {
          Utils.snackBar('Error', 'Failed to reject connection');
        }
      } catch (error) {
        Utils.snackBar('Error', 'Connection rejected');
      }

    });
  }

  void cancelConnectionFromProfile(String connectionUserId) async {
    try {
      final response = await _connectionRepository.cancelConnection({"receiverId": connectionUserId});

      if (response['success'] == true) {
        Utils.snackBar('Success', 'Connection cancelled');
      } else {
        Utils.snackBar('Error', 'We could not cancel that request. Try again.');
      }
    } catch (error) {
      Utils.snackBar('Error', 'Cancelled connection');
    }
  }

  void removeConnectionFromProfile(String connectionUserId) async {
    try {
      final response = await _connectionRepository.removeConnection({"receiverId": connectionUserId});

      if (response['success'] == true) {

        Utils.snackBar('Success', 'Connection removed');
      } else {
        Utils.snackBar('Error', 'We could not remove that connection. Try again.');
      }
    } catch (error) {
      Utils.snackBar('Error', 'We could not remove that connection. Try again.');
    }
  }

  Future<void> getConnectionStatus(String connectionUserId) async {
    try {
      final response = await _connectionRepository.getConnectionStatus({"userId": connectionUserId});
      ConnectionStatusModel connectionStatusModel = ConnectionStatusModel.fromJson(response);

      if (connectionStatusModel.success == true && connectionStatusModel.data != null) {
        connectionStatus.value = connectionStatusModel.data!.connectionStatus ?? 'Unknown';
        connectionType.value = connectionStatusModel.data!.connectionType ?? 'Unknown';
      } else {
      }
    } catch (error) {
      print("Error fetching connection status: $error");
    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}
