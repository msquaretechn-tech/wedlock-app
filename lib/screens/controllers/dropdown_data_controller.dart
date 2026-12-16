import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/data/APIEndpoints.dart';
import '../../app/data/network/network_api_services.dart';

/// Fetches and caches master-data dropdown options from the Wedlock API.
class DropdownDataController extends GetxController {
  static DropdownDataController get instance =>
      Get.isRegistered<DropdownDataController>()
          ? Get.find<DropdownDataController>()
          : Get.put(DropdownDataController(), permanent: true);

  final ApiHelper _apiHelper = ApiHelper();

  final RxBool isLoading = false.obs;

  final RxList<String> citizenshipList = <String>[].obs;
  final RxList<String> religionList = <String>[].obs;
  final RxList<String> casteList = <String>[].obs;
  final RxList<String> communityList = <String>[].obs;
  final RxList<String> incomeList = <String>[].obs;
  final RxList<String> occupationList = <String>[].obs;
  final RxList<String> qualificationList = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllDropdowns();
  }

  /// Refreshes all 7 master-data dropdown lists from the API in parallel.
  Future<void> fetchAllDropdowns() async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';

      await Future.wait([
        _fetchDropdown(Endpoints.getCitizenshipDropdown, citizenshipList, token),
        _fetchDropdown(Endpoints.getReligionDropdown, religionList, token),
        _fetchDropdown(Endpoints.getCasteDropdown, casteList, token),
        _fetchDropdown(Endpoints.getCommunityDropdown, communityList, token),
        _fetchDropdown(Endpoints.getIncomeDropdown, incomeList, token),
        _fetchDropdown(Endpoints.getOccupationDropdown, occupationList, token),
        _fetchDropdown(
            Endpoints.getQualificationDropdown, qualificationList, token),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _fetchDropdown(
    String url,
    RxList<String> target,
    String token,
  ) async {
    try {
      final response = await _apiHelper.getApi(url, token);
      if (response is Map && response['data'] is List) {
        final rawList = response['data'] as List;
        final unique = <String>{};
        for (final entry in rawList) {
          if (entry is Map && entry['value'] != null) {
            final value = entry['value'].toString().trim();
            if (value.isNotEmpty) {
              unique.add(value);
            }
          }
        }
        if (unique.isNotEmpty) {
          target.assignAll(unique);
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Failed to load dropdown from $url: $e');
      }
    }
  }
}
