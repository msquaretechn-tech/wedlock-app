import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/APIEndpoints.dart';
import '../data/network/network_api_services.dart';

class PlanAndSubscriptionRepository {
  final _apiService = ApiHelper();

  Future<dynamic> getAllPlans() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _apiService.getApi(Endpoints.getAllPlan , token! );
    return response;
  }

  Future<dynamic> createCheckoutSession(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _apiService.postApi(data , Endpoints.createCheckoutSession , token! );
    return response;
  }

  Future<dynamic> handlePaymentSuccess(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.postApi(data,Endpoints.handlePaymentProcess,token!);
    return response;
  }

  Future<dynamic> getBillingInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.getApi(Endpoints.getBillingInfo,token!);
    return response;
  }

  Future<dynamic> getSubscriptionHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.getApi(Endpoints.getSubscriptionHistory,token!);
    return response;
  }

  Future<dynamic> verifyApplePurchase(Map<String, dynamic> data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('token') ?? '';
    return _apiService.postApi(data, Endpoints.verifyApplePurchase, token);
  }

  Future<dynamic> verifyGooglePurchase(Map<String, dynamic> data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('token') ?? '';
    return _apiService.postApi(data, Endpoints.verifyGooglePurchase, token);
  }

}
