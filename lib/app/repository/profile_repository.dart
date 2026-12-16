import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/APIEndpoints.dart';
import '../data/network/network_api_services.dart';
import '../models/user_profiles_model.dart';

class ProfileRepository {
  final _apiService = ApiHelper();

  Future<dynamic> getUserProfileDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
        await _apiService.getApi(Endpoints.getUserProfiles, token!);
    return response;
  }

  Future<dynamic> getAllProfiles() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _apiService.getApi(Endpoints.getAllProfile, token!);
    return response;
  }

  Future<dynamic> getFilterCount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
        await _apiService.getApi(Endpoints.getFilterCount, token!);
    return response;
  }

  Future<dynamic> getFilterProfile(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response = await _apiService.getApi1(
      Endpoints.getFilterProfile,
      token!,
      queryParameters: data,
    );
    return response;
  }

  Stream<List<Userdata>> getUserProfilesStream() {
    final StreamController<List<Userdata>> controller =
        StreamController<List<Userdata>>();

    Timer.periodic(const Duration(seconds: 10), (timer) async {
      try {
        final response = await getUserProfileDetails();
        if (response['success'] == true) {
          UserProfilesModel userProfile = UserProfilesModel.fromJson(response);
          controller.add(userProfile.data?.userdata ?? []);
        } else {
          controller.addError('We could not load this. Check your connection and try again.');
        }
      } catch (e) {
        controller.addError(e.toString());
      }
    });

    return controller.stream;
  }

  Future<dynamic> getMatchedProfiles({int page = 1, int pageSize = 10}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final queryParameters = {
      'page': page.toString(),
      'pageSize': pageSize.toString(),
    };

    dynamic response = await _apiService.getApi1(
      Endpoints.getMatchedProfile,
      token!,
      queryParameters: queryParameters,
    );

    return response;
  }

  Future<dynamic> getUserById(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
        await _apiService.postApi(data, Endpoints.getUserById, token!);
    return response;
  }

  Future<dynamic> getProfileList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _apiService.getApi( Endpoints.getProfileId, token!);
    return response;
  }

  Future<dynamic> toggleFavorites(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _apiService.postApi(data, Endpoints.toggleFavorites, token!);
    return response;
  }

  Future<dynamic> removeFavorites(var data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _apiService.postApi(data, Endpoints.removeFavProfile, token!);
    return response;
  }

  Future<dynamic> getFavoritesProfileList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _apiService.getApi( Endpoints.getFavoritesProfile, token!);
    return response;
  }

  Future<dynamic> getDiscoverProfileList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    dynamic response =
    await _apiService.getApi( Endpoints.getDiscoverProfiles, token!);
    return response;
  }

}
