import 'dart:async';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/APIEndpoints.dart';
import '../data/network/network_api_services.dart';

class MyDetailsRepository {
  final _apiService = ApiHelper();

  Future<dynamic> getMyDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.getApi(Endpoints.getMyDetails, token!);
    return response;
  }

  Future<dynamic> getContact() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    return await _apiService.getApi(Endpoints.profileContact, token!);
  }

  Future<dynamic> updateContact(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    return await _apiService.putApi(data, Endpoints.profileContact, token!);
  }

  Future<dynamic> updatesMyLifestyle(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
        await _apiService.putApi(data, Endpoints.updatePersonalDetails, token!);
    return response;
  }

  Future<dynamic> updatesFamilyBackground(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.putApi(
        data, Endpoints.updateFamilyBackground, token!);
    return response;
  }

  Future<dynamic> updatesReligiousBackground(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.putApi(
        data, Endpoints.updateReligiousBackground, token!);
    return response;
  }

  Future<dynamic> updatesLocationBackground(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.putApi(
        data, Endpoints.updateLocationBackground, token!);
    return response;
  }

  Future<dynamic> updatesPersonalBackground(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.putApi(
        data, Endpoints.updatePersonalBackground, token!);
    return response;
  }

  Future<dynamic> updatesEducationalBackground(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.putApi(
        data, Endpoints.updateEducationalBackground, token!);
    return response;
  }

  /// Saves interests via the dedicated endpoint; the controller verifies the
  /// refreshed profile afterwards.
  Future<dynamic> updateInterests(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    return await _apiService.putApi(
        data, Endpoints.updateInterestsAndHobbies, token!);
  }

  /// No dedicated endpoint for onboarding answers yet; same approach as
  /// [updateInterests], verified by the controller after a refresh.
  Future<dynamic> updatePartnerPreferences(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    return await _apiService.putApi(
        data, Endpoints.updatePersonalDetails, token!);
  }

  Future<dynamic> updateProfileImages(List<File> profileImages) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.putMultipartApi(
        profileImages, Endpoints.updateProfileImages, token!);
    return response;
  }

  Future<dynamic> getProfileCompletion() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _apiService.getApi( Endpoints.getProfileCompletion, token!);
    return response;
  }

}
