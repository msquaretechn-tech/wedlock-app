
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/APIEndpoints.dart';
import '../data/network/network_api_services.dart';

class NotificationRepository {
  final _apiService = ApiHelper();

  Future<dynamic> getAllNotification() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.getApi(Endpoints.getAllNotification, token!);

    return response;
  }

  Future<dynamic> deleteNotification(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    dynamic response = await _apiService.deleteApi(Endpoints.deleteNotification, token!,data);
    return response;
  }


}
