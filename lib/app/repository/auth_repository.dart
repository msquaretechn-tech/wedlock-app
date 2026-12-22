import 'package:shared_preferences/shared_preferences.dart';
import '../data/APIEndpoints.dart';
import '../data/network/network_api_services.dart';
import '../models/fcm_token_model.dart';

class AuthRepository {
  final _apiService = NetworkApiServices();
  final _api = ApiHelper();

  Future<dynamic> sendOTP(var data) async {
    dynamic response = await _apiService.postApi(data, Endpoints.sendOTP);
    return response;
  }

  Future<dynamic> verifyOTP(var data) async {
    dynamic response = await _apiService.postApi(data, Endpoints.verifyOTP);
    return response;
  }

  Future<dynamic> setOTP(var data) async {
    dynamic response = await _apiService.postApi(data, Endpoints.setOTP);
    return response;
  }

  Future<dynamic> login(var data) async {
    dynamic response = await _apiService.postApi(data, Endpoints.login);
    return response;
  }

  Future<dynamic> verifyLoginOtp(var data) async {
    dynamic response =
        await _apiService.postApi(data, Endpoints.verifyLoginOtp);
    return response;
  }

  Future<dynamic> forgotPassword(var data) async {
    dynamic response =
        await _apiService.postApi(data, Endpoints.forgotPassword);
    return response;
  }

  Future<dynamic> verifyOTPForForgotPassword(var data) async {
    dynamic response =
        await _apiService.postApi(data, Endpoints.verifyOtpForForgotPassword);
    return response;
  }

  Future<dynamic> resetPassword(var data) async {
    dynamic response = await _apiService.postApi(data, Endpoints.resetPassword);
    return response;
  }

  /// Signed-in user changes their password (needs the current one).
  Future<dynamic> changePassword(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
        await _api.postApi(data, Endpoints.changePassword, token ?? '');
    return response;
  }

  Future<dynamic> logout(var data) async {
    dynamic response = await _apiService.postApi(data, Endpoints.logout);
    return response;
  }

  Future<dynamic> createAndUpdatesFcmToken(FcmTokenModel fcmTokenModel) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
        await _api.postApi(fcmTokenModel, Endpoints.updateFcmToken, token!);
    return response;
  }

  Future<dynamic> deleteMyAccount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _api.deleteApi(Endpoints.deleteMyAccount, token!,{});
    return response;
  }


}
