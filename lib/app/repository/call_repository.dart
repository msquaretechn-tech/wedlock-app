
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/APIEndpoints.dart';
import '../data/network/network_api_services.dart';

class CallRepository {
  final _apiService = ApiHelper();

  Future<dynamic> getCallDuration(String callieId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final String endpoint = '${Endpoints.getCallDuration}/$callieId';
    dynamic response = await _apiService.getApi(endpoint, token!);

    return response;
  }

  Future<dynamic> updateCallDuration(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    dynamic response = await _apiService.putApi(data,Endpoints.updateCallDuration, token!);
    return response;
  }
}
