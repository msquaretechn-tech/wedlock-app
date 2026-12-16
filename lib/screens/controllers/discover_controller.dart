import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../resources/strings/app_strings.dart';
import '../../app/models/filter_model.dart';
import '../../app/repository/profile_repository.dart';
import '../../utils/utils.dart';
import 'dropdown_data_controller.dart';

class DiscoverController extends GetxController {
  final ProfileRepository _repository = ProfileRepository();
  final RxString selectedFromAge = ''.obs;
  final RxString selectedToAge = ''.obs;
  final RxString selectedFromHeight = ''.obs;
  final RxString selectedToHeight = ''.obs;
  final RxString selectedIncome = ''.obs;
  var errorMessage = ''.obs;
  var isLoading = true.obs;
  var filterCountData = {}.obs;
  var filterpProfiles = <Profiles>[].obs;

  final List<String> fromAgeList = List.generate(48, (index) => (18 + index).toString());
  final List<String> toAgeList = List.generate(48, (index) => (18 + index).toString());
  final List<String> fromHeightList = List.generate(8, (index) => '${3 + index}\'');
  final List<String> toHeightList = List.generate(8, (index) => '${3 + index}\'');
  RxList<String> get incomeList => DropdownDataController.instance.incomeList;

  @override
  void onInit() {
    super.onInit();
    loadSelectedValues();
    getFilterProfile();
  }

  Future<void> getFilterCount() async {
    isLoading.value = true;
    try {
      final response = await _repository.getFilterCount();

      if (response['success'] == true) {

        filterCountData.value = response['data'];
      } else {
        errorMessage.value = AppStrings.noDataAvailable;
      }
    } catch (e) {
      errorMessage.value = 'We could not load this. Check your connection and try again.a: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getFilterProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? hasChild = prefs.getString(PreferencesString.HasChild);
    String? selectedSmokingHabits = prefs.getString(PreferencesString.selectedOptionSmokingHabits);
    String? selectedIncome = prefs.getString(PreferencesString.selectedIncome);
    String? heightRange = prefs.getString(PreferencesString.heightRange);
    List<String>? selectedQualification = prefs.getStringList(PreferencesString.selectedQualifications);
    String? ageRange = prefs.getString(PreferencesString.ageRange);
    List<String>? maritalStatus = prefs.getStringList(PreferencesString.selectedMaritalStatus);
    List<String>? religion = prefs.getStringList(PreferencesString.selectedReligion);
    List<String>? ethnicity = prefs.getStringList(PreferencesString.selectedEthnicity);
    List<String>? eatingHabits = prefs.getStringList(PreferencesString.selectedEatingHabits);
    List<String>? community = prefs.getStringList(PreferencesString.selectedCommunity);
    List<String>? workingAs = prefs.getStringList(PreferencesString.selectedWorkingAs);

    List<String>? maritalStatusProcessed = processStringList(maritalStatus);
    List<String>? religionProcessed = processStringList(religion);
    List<String>? ethnicityProcessed = processStringList(ethnicity);
    List<String>? eatingHabitsProcessed = processStringList(eatingHabits);
    List<String>? communityProcessed = processStringList(community);

    Map<String, dynamic> data = {};

    if (ageRange != null && ageRange.isNotEmpty) data["ageRange"] = ageRange;
    if (heightRange != null && heightRange.isNotEmpty) data["heightRange"] = heightRange;
    if (selectedIncome != null && selectedIncome.isNotEmpty) data["income"] = selectedIncome;
    if (religionProcessed != null && religionProcessed.isNotEmpty) data["religion"] = religionProcessed;
    if (ethnicityProcessed != null && ethnicityProcessed.isNotEmpty) data["ethnicity"] = ethnicityProcessed;
    if (selectedQualification != null && selectedQualification.isNotEmpty && !selectedQualification.contains(AppStrings.all)) data["highestQualification"] = selectedQualification;
    if (selectedSmokingHabits != null && selectedSmokingHabits.isNotEmpty) data["smokingHabbit"] = selectedSmokingHabits;
    // "All" means no Working As filter, so it is not sent.
    if (workingAs != null && workingAs.isNotEmpty && !workingAs.contains(AppStrings.all)) {
      data["workingwith"] = workingAs;
    }
    if (maritalStatusProcessed != null && maritalStatusProcessed.isNotEmpty) data["maritalStatus"] = maritalStatusProcessed;
    if (eatingHabitsProcessed != null && eatingHabitsProcessed.isNotEmpty) data["eatingHabbits"] = eatingHabitsProcessed;
    if (communityProcessed != null && communityProcessed.isNotEmpty) data["community"] = communityProcessed;

    isLoading.value = true;
    print("getFilterProfile requesting data: $data");
    try {
      final response = await _repository.getFilterProfile(data);

      if (response != null) {
        FilterModel filterModel = FilterModel.fromJson(response);
        if (filterModel.success == true && filterModel.data?.profiles != null) {
          filterpProfiles.clear();
          List<Profiles> validProfiles = filterModel.data!.profiles!.where((profile) {
            return profile.displayName != null && profile.displayName!.isNotEmpty;
          }).toList();

          if (validProfiles.isNotEmpty) {
            filterpProfiles.addAll(validProfiles);
          } else {
            errorMessage.value = AppStrings.noValidProfile;
          }
        } else {
          errorMessage.value = AppStrings.noDataAvailable;
        }
      } else {
        errorMessage.value = AppStrings.noDataAvailable;
      }



    } catch (e) {
      print("getFilterProfile Error details: $e");
      errorMessage.value = 'We could not load this. Check your connection and try again.: $e';
      Utils.snackBar('Error', errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  /// Resets the on-screen dropdown values (age, height, income).
  void resetFilterSelections() {
    selectedFromAge.value = '';
    selectedToAge.value = '';
    selectedFromHeight.value = '';
    selectedToHeight.value = '';
    selectedIncome.value = '';
  }

  Future<void> clearFilterProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    List<String> keysToRemove = [
      'HasChild',
      'selectedOptionSmokingHabits',
      'selectedIncome',
      'heightRange',
      'selectedOptionQualification',
      'selectedQualifications',
      'ageRange',
      'selectedMaritalStatus',
      'selectedReligion',
      'selectedEthnicity',
      'selectedEatingHabits',
      'selectedCommunity',
      'selectedOptionWorkingWith',
      'selectedWorkingAs',
    ];

    // Remove each key from SharedPreferences
    for (String key in keysToRemove) {
      await prefs.remove(key);
      print('Removed key: $key');
    }

    print('All specified keys have been removed from SharedPreferences.');
  }


  List<String>? processStringList(List<String>? list) {
    return list?.map((item) {
      return item.split(" (")[0];
    }).toList();
  }

  void setSelectedFromAge(String newAge) {
    selectedFromAge.value = newAge;
    updateAgeRange();
  }

  void setSelectedToAge(String newAge) {
    selectedToAge.value = newAge;
    updateAgeRange();
  }

  void setSelectedFromHeight(String newHeight) {
    selectedFromHeight.value = newHeight;
    updateHeightRange();
  }

  void setSelectedToHeight(String newHeight) {
    selectedToHeight.value = newHeight;
    updateHeightRange();
  }

  void setSelectedIncome(String newIncome) {
    selectedIncome.value = newIncome;
    saveSelectedIncome(); // Save income separately
  }

  void updateAgeRange() {
    if (selectedFromAge.isNotEmpty && selectedToAge.isNotEmpty) {
      String ageRange = '${selectedFromAge.value}-${selectedToAge.value}';
      saveSelectedRange(AppStrings.ageRange, ageRange);
    }
  }

  void updateHeightRange() {
    if (selectedFromHeight.isNotEmpty && selectedToHeight.isNotEmpty) {
      String heightRange = '${selectedFromHeight.value}-${selectedToHeight.value}';
      saveSelectedRange(PreferencesString.heightRange, heightRange);
    }
  }

  Future<void> saveSelectedIncome() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(PreferencesString.selectedIncome, selectedIncome.value);
  }

  Future<void> saveSelectedRange(String key, String range) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, range);
  }

  Future<void> loadSelectedValues() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Load and split the age range
    String? ageRange = prefs.getString(PreferencesString.ageRange);
    if (ageRange != null) {
      List<String> ages = ageRange.split('-');
      if (ages.length == 2) {
        selectedFromAge.value = ages[0];
        selectedToAge.value = ages[1];
      }
    }

    // Load and split the height range
    String? heightRange = prefs.getString(PreferencesString.heightRange);
    if (heightRange != null) {
      List<String> heights = heightRange.split('-');
      if (heights.length == 2) {
        selectedFromHeight.value = heights[0];
        selectedToHeight.value = heights[1];
      }
    }

    // Load the income selection
    String? income = prefs.getString(PreferencesString.selectedIncome);
    if (income != null) {
      selectedIncome.value = income;
    }

  }

}
