import 'package:get/get.dart';
import 'package:wedlock_application/app/models/notification_model.dart';
import 'package:wedlock_application/app/repository/notification_repository.dart';

class NotificationController extends GetxController {
  final NotificationRepository _repository = NotificationRepository();

  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var notifications = <Data>[].obs;

  @override
  void onInit() {
    super.onInit();
    getAllNotification();
  }

  Future<void> getAllNotification() async {
    isLoading.value = true;
    try {
      final response = await _repository.getAllNotification();

      if (response['success'] == true) {
        final notification = NotificationModel.fromJson(response);
        if (notification.success == true && notification.data != null) {
          notifications.value = notification.data!;
        } else {
          errorMessage.value = 'No notifications available';
        }
      }
    } catch (e) {
      errorMessage.value = 'We could not load this. Check your connection and try again.: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    isLoading.value = true;
    try {
      final response = await _repository.deleteNotification({"notificationId": notificationId});

      if (response['success'] == true) {
        notifications.removeWhere((notification) => notification.notificationId == notificationId);
      } else {
        errorMessage.value = 'We could not clear that notification. Try again.';
      }
    } catch (e) {
      errorMessage.value = 'We could not clear that notification. Try again.';
    } finally {
      isLoading.value = false;
    }
  }

}
