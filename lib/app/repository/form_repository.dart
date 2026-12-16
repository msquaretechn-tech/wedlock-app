import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/other_details_model.dart';
import '../models/qualification_details_Model.dart';
import '../data/APIEndpoints.dart';
import '../data/network/network_api_services.dart';
import '../models/location_details_model.dart';
import '../models/personalDetailsModel.dart';

class FormRepository {
  final _apiService = ApiHelper();

  Future<dynamic> addPersonalDetails(
      PersonalDetailsModel personalDetails) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.postApi(
        personalDetails, Endpoints.addPersonalDetails, token!);
    return response;
  }

  Future<dynamic> addQualificationDetails(
      QualificationDetailsModel qualificationDetails) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.postApi(
        qualificationDetails, Endpoints.addQualificationDetails, token!);
    return response;
  }

  Future<dynamic> addLocationDetails(
      LocationDetailsModel locationDetails) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.postApi(
        locationDetails, Endpoints.addLocationDetails, token!);
    return response;
  }

  Future<dynamic> addOtherDetails(OtherDetailsModel otherDetails) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.postApi(
        otherDetails, Endpoints.addOtherDetails, token!);
    return response;
  }

  Future<dynamic> uploadProfileImages(List<File> profileImages) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.postMultipartApi(
        profileImages, Endpoints.addProfileImage, token!);
    return response;
  }
}
