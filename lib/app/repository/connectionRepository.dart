import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/APIEndpoints.dart';
import '../data/network/network_api_services.dart';

class ConnectionRepository {
  final _apiService = ApiHelper();

  Future<dynamic> addConnection(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    dynamic response = await _apiService.postApi(data, Endpoints.addConnection, token!);
    return response;
  }

  Future<dynamic> acceptConnection(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    dynamic response = await _apiService.postApi(data, Endpoints.acceptConnection, token!);
    return response;
  }

  Future<dynamic> rejectConnection(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    dynamic response = await _apiService.postApi(data, Endpoints.rejectConnection, token!);
    return response;
  }

  Future<dynamic> removeConnection(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    dynamic response = await _apiService.postApi(data, Endpoints.removeConnection, token!);
    return response;
  }

  Future<dynamic> cancelConnection(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    dynamic response = await _apiService.postApi(data, Endpoints.cancelConnection, token!);
    return response;
  }

  Future<dynamic> getConnectionStatus(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    dynamic response = await _apiService.postApi(data, Endpoints.getConnectionStatus, token!);
    return response;
  }

  Future<dynamic> getMyConnection() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    dynamic response = await _apiService.getApi(Endpoints.getMyConnection, token!);
    return response;
  }
}
