
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/resources/data/australian_visa_subclasses.dart';
import 'package:wedlock_application/resources/data/wedlock_visa_options.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../resources/strings/app_strings.dart';
import '../../resources/strings/profile_options.dart';
import '../../app/models/my_details_model.dart';
import '../../app/repository/my_details_repository.dart';
import '../../utils/utils.dart';
import '../../utils/time_format.dart';
import 'dropdown_data_controller.dart';

class MyDetailsController extends GetxController {
  final MyDetailsRepository _repository = MyDetailsRepository();

  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var displayNameController = TextEditingController();
  var aboutController = TextEditingController();
  var currentLocationController = TextEditingController();
  var cityOfResidenceController = TextEditingController();
  var fatherOccupationController = TextEditingController();
  var motherOccupationController = TextEditingController();

  final List<String> ageList = List.generate(48, (index) => (18 + index).toString());
  final List<String> genderList = ['Man', 'Woman', 'Nonbinary'];
  RxList<String> get religionList => DropdownDataController.instance.religionList;
  final List<String> maritalStatusList = ProfileOptions.maritalStatus;

  RxList<String> get occupationList =>
      DropdownDataController.instance.occupationList;
  RxList<String> get educationList =>
      DropdownDataController.instance.qualificationList;
  RxList<String> get incomeList => DropdownDataController.instance.incomeList;

  final List<String> heightList = List.generate(8, (index) => '${3 + index} "');
  final List<String> weightList = List.generate(100, (index) => '${30 + index} KG');
  final List<String> bodyTypeList = [
    "Slim",
    "Athletic",
    "Average",
    "Curvy",
    "Heavy",
    "Muscular",
    "Petite",
    "Lean",
    "Stocky",
    "Plus Size",
    "Toned",
    "Broad",
    "Tall",
    "Short",
    "Fit",
    "Brawny",
    "Slender",
    "Voluptuous",
    "Pear-Shaped",
    "Hourglass"
  ];
  final List<String> languageList = [
    "English",
    "Spanish",
    "Mandarin",
    "Hindi",
    "Arabic",
    "French",
    "German",
    "Portuguese",
    "Bengali",
    "Russian",
    "Japanese",
    "Korean",
    "Italian",
    "Turkish",
    "Vietnamese",
    "Persian",
    "Polish",
    "Dutch",
    "Greek",
    "Thai",
    "Swedish",
    "Norwegian",
    "Danish",
    "Finnish",
    "Hebrew",
    "Malay",
    "Indonesian",
    "Swahili",
    "Tagalog",
    "Czech"
  ];
  final List<String> smokingHabitsList = ProfileOptions.smokingHabits;
  final List<String> drinkingHabitsList = [
    "Non-Drinker",
    "Occasional Drinker",
    "Social Drinker",
    "Regular Drinker",
    "Heavy Drinker",
  ];
  final List<String> dietList = ProfileOptions.eatingHabits;

  final List<String> siblingsList = List.generate(7, (index) => (1 + index).toString());
  final List<String> livingWithFamilyList = ['Yes', 'No'];

  final List<String> nationalityList = [
    "American",
    "Canadian",
    "Mexican",
    "Brazilian",
    "Argentinian",
    "British",
    "French",
    "German",
    "Italian",
    "Spanish",
    "Portuguese",
    "Dutch",
    "Russian",
    "Chinese",
    "Japanese",
    "Korean",
    "Indian",
    "Pakistani",
    "Bangladeshi",
    "Sri Lankan",
    "Australian",
    "New Zealander",
    "South African",
    "Egyptian",
    "Nigerian",
    "Kenyan",
    "Turkish",
    "Saudi Arabian",
    "Iranian",
    "Iraqi",
    "Afghan",
    "Indonesian",
    "Malaysian",
    "Filipino",
    "Vietnamese",
    "Thai",
    "Greek",
    "Polish",
    "Swedish",
    "Norwegian",
    "Finnish",
    "Danish",
    "Irish",
    "Scottish",
    "Welsh",
    "Austrian",
    "Swiss",
    "Belgian",
    "Czech",
    "Hungarian",
    "Romanian",
    "Bulgarian",
    "Moroccan",
    "Algerian",
    "Chilean",
    "Colombian",
    "Peruvian",
    "Venezuelan",
    "Cuban"
  ];
  RxList<String> get citizenshipList =>
      DropdownDataController.instance.citizenshipList;
  final List<String> residencyVisaStatusOptions =
      australianVisaStatuses.map((v) => v.label).toList();

  final List<String> communityList = ProfileOptions.ethnicity;
  final List<String> subCommunityList = [
    "Ashkenazi Jewish",
    "Sephardic Jewish",
    "Mizrahi Jewish",
    "Punjabi Sikh",
    "Punjabi Hindu",
    "Tamil Brahmin",
    "Gujarati Patel",
    "Sindhi Baloch",
    "Pashtun Afridi",
    "Yoruba Egba",
    "Igbo Nri",
    "Zulu Nkosi",
    "Rajput Thakur",
    "Jat Sikh",
    "Marathi Deshastha",
    "Tamil Vanniyar",
    "Gujarati Lohana",
    "Brahmin Iyer",
    "Afghan Pashtun",
    "Tibetan Khampa",
    "Slavic Russian",
    "Finnic Ugric",
    "Baloch Rind",
    "Berber Kabyle",
    "Kurdish Sorani",
    "Maori Ngāpuhi",
    "Inuit Nunavut",
    "Turkic Uighur",
    "Pashtun Durrani",
    "Gujarati Leuva",
    "Gujarati Kadva",
    "Sindhi Hindu",
    "Rajput Chauhan",
    "Rajput Sisodia",
    "Tamil Chettiar",
    "Mestizo Ladino",
    "Afro-Caribbean Creole",
    "Maasai Iloshon",
    "Igbo Aro",
    "Yoruba Oyo",
    "Mongol Khalkha",
    "Malayalee Nair",
    "Oriya Khandayat",
    "Marathi Chitpavan",
    "Armenian Orthodox",
    "Druze Jabal",
    "Pathan Yusufzai"
  ];
  final List<String> gothraList = [
    "Bharadwaj",
    "Kashyap",
    "Vasishta",
    "Atri",
    "Gautam",
    "Agastya",
    "Kaundinya",
    "Bhrigu",
    "Vishwamitra",
    "Angiras",
    "Shandilya",
    "Katyayan",
    "Kapila",
    "Parashar",
    "Maitreya",
    "Kaushik",
    "Haritasya",
    "Jamdagni",
    "Sankritya",
    "Mudgala",
    "Chyavana",
    "Pulastya",
    "Marichi",
    "Mandavya",
    "Pulaha",
    "Dhananjaya",
    "Upamanyu",
    "Srivatsa",
    "Somavamsha",
    "Vaikhanasa"
  ];
  final List<String> motherTongueList = [
    "English",
    "Mandarin",
    "Hindi",
    "Spanish",
    "Bengali",
    "Portuguese",
    "Russian",
    "Japanese",
    "Punjabi",
    "German",
    "Javanese",
    "Korean",
    "Telugu",
    "French",
    "Marathi",
    "Turkish",
    "Tamil",
    "Vietnamese",
    "Urdu",
    "Italian",
    "Arabic",
    "Gujarati",
    "Persian",
    "Polish",
    "Kannada",
    "Ukrainian",
    "Malayalam",
    "Odia",
    "Thai",
    "Dutch",
    "Pashto",
    "Sinhala",
    "Malay",
    "Romanian",
    "Swahili",
    "Tagalog",
    "Hungarian",
    "Greek",
    "Czech",
    "Hebrew",
    "Amharic",
    "Burmese",
    "Khmer",
    "Lao",
    "Nepali",
    "Zulu",
    "Xhosa",
    "Shona",
    "Hausa",
    "Igbo",
    "Yoruba",
    "Fijian",
    "Tigrinya",
    "Somali",
    "Maori",
    "Mongolian",
    "Kazakh",
    "Tatar"
  ];

  final RxString selectedSiblings = ''.obs;
  final RxString selectedWithFamily = ''.obs;

  final RxString selectedCommunity = ''.obs;
  final RxString selectedSubCommunity = ''.obs;
  final RxString selectedGothra = ''.obs;
  final RxString selectedMothertongue = ''.obs;

  final RxString selectedNationality = ''.obs;
  final RxString selectedCityzenship = ''.obs;
  final RxString selectedResidencyVisaStatus = ''.obs;

  /// Country and state for the Location edit pop-up (same values onboarding
  /// saves). Changing the country clears the state.
  final RxString selectedProfileCountry = ''.obs;
  final RxString selectedProfileState = ''.obs;

  /// Birth details for the Religious edit pop-up, in the formats sign-up
  /// saves: date yyyy-MM-dd, time like "4:54 PM".
  final RxString selectedBirthDate = ''.obs;
  final RxString selectedBirthTime = ''.obs;
  final TextEditingController placeOfBirthController = TextEditingController();

  void setProfileCountry(String country) {
    if (country == selectedProfileCountry.value) return;
    selectedProfileCountry.value = country;
    selectedProfileState.value = '';
  }

  final RxString selectedAge = ''.obs;
  final RxString selectedGender = ''.obs;
  final RxString selectedReligion = ''.obs;
  final RxString selectedMaritalStatus = ''.obs;
  final RxString selectedOccupation = ''.obs;
  final RxString selectedWorkingStatus = ''.obs;
  final List<String> workingStatusList = const [
    'Employed', 'Self-Employed', 'Business Owner', 'Freelancer',
    'Student', 'Homemaker', 'Not Working', 'Retired', 'Other',
  ];
  final RxString selectedEducation = ''.obs;
  final RxString selectedIncome = ''.obs;

  final RxString selectedHeight = ''.obs;
  final RxString selectedWeight = ''.obs;
  final RxString selectedBodyType = ''.obs;
  final RxString selectedLanguage = ''.obs;
  final RxString selectedSmoking = ''.obs;
  final RxString selectedDrink = ''.obs;
  final RxString selectedDiet = ''.obs;

  late  var totalProfileCompletion = ''.obs;

  var myDetails = MyDetailsModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var fieldError = ''.obs;

  FirebaseAuth mAuth = FirebaseAuth.instance;
  final FirebaseDatabase _db = FirebaseDatabase.instance;

  void validateField(String value) {
    if (value.isEmpty) {
      fieldError.value = '';
    } else {
      fieldError.value = '';
    }
  }

  void setSelectedAge(String newAge) {
    selectedAge.value = newAge;
  }
  void setSelectedGender(String newGender) {
    selectedGender.value = newGender;
  }
  void setSelectedReligion(String newReligion) {
    selectedReligion.value = newReligion;
  }

  void setSelectedSiblings(String newValue) {
    selectedSiblings.value = newValue;
  }

  void setSelectedWithFamily(String newValue) {
    selectedWithFamily.value = newValue;
  }

  void setSelectedCommunity(String newValue) {
    selectedCommunity.value = newValue;
  }

  void setSelectedSubCommunity(String newValue) {
    selectedSubCommunity.value = newValue;
  }

  void setSelectedGothra(String newValue) {
    selectedGothra.value = newValue;
  }

  void setSelectedMotherTongue(String newValue) {
    selectedMothertongue.value = newValue;
  }

  void setSelectedMaritalStatus(String newStatus) {
    selectedMaritalStatus.value = newStatus;
  }

  void setSelectedOccupation(String newOccupation) {
    selectedOccupation.value = newOccupation;
  }

  void setSelectedIncome(String newIncome) {
    selectedIncome.value = newIncome;
  }

  void setSelectedEducation(String newEducation) {
    selectedEducation.value = newEducation;
  }

  void setSelectedHeight(String newValue) {
    selectedHeight.value = newValue;
  }

  void setSelectedWeight(String newValue) {
    selectedWeight.value = newValue;
  }

  void setSelectedBodyType(String newValue) {
    selectedBodyType.value = newValue;
  }
  void setSelectedLanguage(String newValue) {
    selectedLanguage.value = newValue;
  }

  void setSelectedSmokingHabits(String newValue) {
    selectedSmoking.value = newValue;
  }

  void setSelectedDrinkingHabits(String newValue) {
    selectedDrink.value = newValue;
  }

  void setSelectedDiet(String newValue) {
    selectedDiet.value = newValue;
  }

  void setSelectedNationality(String newValue) {
    selectedNationality.value = newValue;
  }

  void setSelectedCitizenship(String newValue) {
    selectedCityzenship.value= newValue;
  }

  void setSelectedResiencyVisaStatus(String newValue) {
    selectedResidencyVisaStatus.value = newValue;
  }


  var uploadedImages = <File>[].obs;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null && uploadedImages.length < 3) {
      uploadedImages.add(File(image.path));
    }
  }

  void removeImage(int index) {
    uploadedImages.removeAt(index);

  }


  @override
  void onInit() {
    super.onInit();
    fetchMyDetails();
  }

  Future<void> fetchMyDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? userId = mAuth.currentUser?.uid;

    isLoading.value = true;
    errorMessage.value = '';
    try {
      final response = await _repository.getMyDetails();
      await getProfileCompletion();
      if (response != null) {
        final parsed = MyDetailsModel.fromJson(response);
        final firstData =
            (parsed.data != null && parsed.data!.isNotEmpty) ? parsed.data!.first : null;
        if (firstData == null) {
          errorMessage.value = AppStrings.noDataAvailable;
          return;
        }
        myDetails.value = parsed;

        final images = firstData.profileImage;
        final imageUrl = (images != null && images.isNotEmpty) ? images.first : "";

        if (userId != null && userId.isNotEmpty) {
          await _db.ref('users').child(userId).update({
            'firstName': firstData.basicLifestye?.firstName,
            'lastName': firstData.basicLifestye?.lastName,
            'displayName': firstData.basicLifestye?.displayName,
            'profilePic': imageUrl,
          });
        }

        await prefs.setString(PreferencesString.profilePic, imageUrl);

        // Used as the caller name on video and voice calls.
        final basic = firstData.basicLifestye;
        final callName = [basic?.displayName, basic?.firstName]
            .firstWhere((n) => n != null && n.trim().isNotEmpty, orElse: () => null);
        if (callName != null) {
          await prefs.setString(PreferencesString.displayName, callName.trim());
        }

        _populateFields(myDetails.value);
      } else {
        errorMessage.value = AppStrings.noDataAvailable;
      }
    } catch (e) {
      debugPrint('fetchMyDetails error: $e');
      errorMessage.value = 'We could not load this. Check your connection and try again.';
    } finally {
      isLoading.value = false;
    }
  }

  void _populateFields(var details) {

    firstNameController.text = myDetails.value.data?.first.basicLifestye?.firstName ?? '';
    lastNameController.text = myDetails.value.data?.first.basicLifestye?.lastName ?? '';
    displayNameController.text = myDetails.value.data?.first.basicLifestye?.displayName ?? '';
    aboutController.text = myDetails.value.data?.first.basicLifestye?.about ?? '';

    currentLocationController.text = myDetails.value.data?.first.locationBackground?.currentLocation ?? '';
    cityOfResidenceController.text = myDetails.value.data?.first.locationBackground?.cityOfResidence ?? '';

    fatherOccupationController.text = myDetails.value.data?.first.familyDetails?.fatherOccupation ?? '';
    motherOccupationController.text = myDetails.value.data?.first.familyDetails?.motherOccupation ?? '';

    setSelectedSiblings(myDetails.value.data?.first.familyDetails?.numberOfSiblings ?? '');
    setSelectedWithFamily(myDetails.value.data?.first.familyDetails?.livingWithFamily ?? '');

    setSelectedNationality(myDetails.value.data?.first.locationBackground?.nationality ?? '');
    setSelectedCitizenship(myDetails.value.data?.first.locationBackground?.citizenShip ?? '');
    setSelectedResiencyVisaStatus(myDetails.value.data?.first.locationBackground?.residencyVisaStatus ?? '');
    selectedProfileCountry.value = myDetails.value.data?.first.locationBackground?.country ?? '';
    selectedProfileState.value = myDetails.value.data?.first.locationBackground?.state ?? '';
    // Older profiles store "2001-07-06 00:00:00.000"; keep the date part.
    selectedBirthDate.value = (myDetails.value.data?.first.religiousBackground?.dateOfBirth ?? '').split(RegExp(r'[ T]')).first;
    selectedBirthTime.value = toTime24(myDetails.value.data?.first.religiousBackground?.timeOfBirth);
    placeOfBirthController.text = myDetails.value.data?.first.religiousBackground?.placeOfBirth ?? '';

    setSelectedGender(myDetails.value.data?.first.basicLifestye?.gender ?? '');
    setSelectedAge(myDetails.value.data?.first.basicLifestye?.age ?? '');
    setSelectedReligion(myDetails.value.data?.first.religiousBackground?.religion ?? '');
    setSelectedCommunity(myDetails.value.data?.first.religiousBackground?.community ?? '');
    setSelectedSubCommunity(myDetails.value.data?.first.religiousBackground?.subCommunity ?? '');
    setSelectedGothra(myDetails.value.data?.first.religiousBackground?.gothra ?? '');
    setSelectedMotherTongue(myDetails.value.data?.first.religiousBackground?.motherTongue ?? '');

    setSelectedMaritalStatus(myDetails.value.data?.first.basicLifestye?.maritalStatus ?? '');
    setSelectedIncome(myDetails.value.data?.first.educationAndFinancial?.income ?? '');
    setSelectedEducation(myDetails.value.data?.first.educationAndFinancial?.qualification ?? '');
    setSelectedOccupation(myDetails.value.data?.first.educationAndFinancial?.occupation ?? '');
    selectedWorkingStatus.value = myDetails.value.data?.first.educationAndFinancial?.workingStatus ?? '';

    setSelectedHeight(myDetails.value.data?.first.personalBackground?.height ?? '');
    setSelectedWeight(myDetails.value.data?.first.personalBackground?.weight ?? '');
    setSelectedBodyType(myDetails.value.data?.first.personalBackground?.bodyType ?? '');
    setSelectedLanguage(myDetails.value.data?.first.personalBackground?.language ?? '');
    setSelectedSmokingHabits(myDetails.value.data?.first.personalBackground?.smokingHabbit ?? '');
    setSelectedDrinkingHabits(myDetails.value.data?.first.personalBackground?.drinkingHabbit ?? '');
    setSelectedDiet(myDetails.value.data?.first.personalBackground?.diet ?? '');
  }

  Future<void> _runProfileUpdate(Future<dynamic> Function() updateCall) async {
    isLoading.value = true;
    try {
      await updateCall();
      await fetchMyDetails();
    } catch (e) {
      debugPrint('Profile update error: $e');
      Utils.snackBar(
        AppStrings.error,
        'Could not save your changes. Please try again.',
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Saves the user's interests. Returns true only if the refreshed profile
  /// actually contains them, so the UI never claims a save that didn't stick.
  Future<bool> updateInterests(List<String> interests) async {
    isLoading.value = true;
    try {
      await _repository.updateInterests({
        "hobbies": interests,
      });
      await fetchMyDetails();
      final saved = myDetails.value.data?.first.interestAndHobbies ?? [];
      final ok = saved.length == interests.length &&
          interests.every(saved.contains);
      if (!ok) {
        Utils.snackBar(
          AppStrings.error,
          'Your interests could not be saved yet. Please try again later.',
        );
      }
      return ok;
    } catch (e) {
      debugPrint('updateInterests error: $e');
      Utils.snackBar(
        AppStrings.error,
        'Could not save your changes. Please try again.',
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Saves partner preferences (onboarding answers keyed by questionId).
  /// Returns true only if the refreshed profile contains the new values.
  Future<bool> updatePartnerPreferences(Map<int, String> answers) async {
    isLoading.value = true;
    try {
      final list = [
        for (final e in answers.entries)
          {'questionId': e.key, 'answerValue': e.value},
      ];
      await _repository.updatePartnerPreferences({
        'answer': list,
        'partner_preferences': list,
      });
      await fetchMyDetails();
      final saved = myDetails.value.data?.first.onboardingAnswers ?? {};
      final ok = answers.entries.every((e) => saved[e.key] == e.value);
      if (!ok) {
        Utils.snackBar(
          AppStrings.error,
          'Your partner preferences could not be saved yet. Please try again later.',
        );
      }
      return ok;
    } catch (e) {
      debugPrint('updatePartnerPreferences error: $e');
      Utils.snackBar(
        AppStrings.error,
        'Could not save your changes. Please try again.',
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updatesMyLifeStyle() async {
    final data = {
      "firstName": firstNameController.value.text,
      "lastName": lastNameController.value.text,
      "displayName": displayNameController.value.text,
      "aboutYourSelf": aboutController.value.text,
      "maritalStatus": selectedMaritalStatus.value,
    };
    await _runProfileUpdate(() => _repository.updatesMyLifestyle(data));
  }

  Future<void> updatesFamilyBackground() async {
    final data = {
      "fatherOccupation": fatherOccupationController.value.text,
      "motherOccupation": motherOccupationController.value.text,
      "numberOfSiblings": selectedSiblings.value,
      "livingWithFamily": selectedWithFamily.value,
    };
    await _runProfileUpdate(() => _repository.updatesFamilyBackground(data));
  }

  Future<void> updatesEducationalBackground() async {
    final data = {
      "qualification": selectedEducation.value,
      "occupation": selectedOccupation.value,
      "currentWorkingStatus": selectedWorkingStatus.value,
      "workingStatus": selectedWorkingStatus.value,
      "income": selectedIncome.value,
    };
    await _runProfileUpdate(() => _repository.updatesEducationalBackground(data));
  }

  Future<void> updatesPersonalBackground() async {
    final data = {
      "height": selectedHeight.value,
      "weight": selectedWeight.value,
      "bodyType": selectedBodyType.value,
      "language": selectedLanguage.value,
      "smokingHabbit": selectedSmoking.value,
      "drinkingHabbit": selectedDrink.value,
      "diet": selectedDiet.value,
    };
    await _runProfileUpdate(() => _repository.updatesPersonalBackground(data));
  }

  Future<void> updatesLocationBackground() async {
    final data = {
      "country": selectedProfileCountry.value,
      "state": selectedProfileState.value,
      "currentLocation": currentLocationController.value.text,
      "cityOfResidence": cityOfResidenceController.value.text,
      "nationality": selectedNationality.value,
      "citizenShip": selectedCityzenship.value,
      // Citizens of Australia / New Zealand have no visa status (field hidden).
      "residencyVisaStatus":
          visaStatusImpliedByCitizenship(selectedCityzenship.value) ??
              selectedResidencyVisaStatus.value,
    };
    await _runProfileUpdate(() => _repository.updatesLocationBackground(data));
  }

  Future<void> updatesReligiousBackground() async {
    final data = {
      "religion": selectedReligion.value,
      "community": selectedCommunity.value,
      "subCommunity": selectedSubCommunity.value,
      "gothra": selectedGothra.value,
      "motherTongue": selectedMothertongue.value,
      "timeOfBirth": selectedBirthTime.value,
      "dateOfBirth": selectedBirthDate.value,
      "placeOfBirth": placeOfBirthController.text.trim(),
    };
    await _runProfileUpdate(() => _repository.updatesReligiousBackground(data));
  }

  /// Clears religion, community (ethnicity), sub-community, gothra, mother
  /// tongue and nationality from the profile. Other location fields are kept.
  Future<bool> removeSensitiveInformation() async {
    isLoading.value = true;
    try {
      final rel = myDetails.value.data?.first.religiousBackground;
      await _repository.updatesReligiousBackground({
        "religion": "",
        "community": "",
        "subCommunity": "",
        "gothra": "",
        "motherTongue": "",
        // Birth details are not part of this removal — send them back as-is.
        "timeOfBirth": rel?.timeOfBirth ?? "",
        "dateOfBirth": rel?.dateOfBirth ?? "",
        "placeOfBirth": rel?.placeOfBirth ?? "",
      });
      final loc = myDetails.value.data?.first.locationBackground;
      await _repository.updatesLocationBackground({
        "country": loc?.country ?? "",
        "state": loc?.state ?? "",
        "currentLocation": loc?.currentLocation ?? "",
        "cityOfResidence": loc?.cityOfResidence ?? "",
        "nationality": "",
        "citizenShip": loc?.citizenShip ?? "",
        "residencyVisaStatus": loc?.residencyVisaStatus ?? "",
      });
      await fetchMyDetails();
      Utils.snackBar('Removed', 'Your sensitive information has been cleared.');
      return true;
    } catch (e) {
      debugPrint('removeSensitiveInformation error: $e');
      Utils.snackBar(
        AppStrings.error,
        'Could not remove your information. Please try again.',
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

   void updateProfileImage() async {
    if (uploadedImages.isEmpty) {
      Utils.snackBar(AppStrings.error, AppStrings.noImageSelected);
      isLoading.value = false;
    } else {
      isLoading.value = true;

      try {
        final response = await _repository.updateProfileImages(uploadedImages.toList());
        debugPrint(response.toString());

        if (response[AppStrings.apiSuccess] == true) {
          await fetchMyDetails();
        } else {
          Utils.snackBar(AppStrings.error, AppStrings.failToUpdate);
        }
      } catch (error) {
        Utils.snackBar(AppStrings.error, 'Could not upload photo. Please try again.');
      } finally {
        isLoading.value = false;
      }
    }
  }

  Future<void> getProfileCompletion() async {
    try {
      final response = await _repository.getProfileCompletion();
      if (response != null && response['success'] == true) {
        totalProfileCompletion.value = response['percentage'].toString();
      }
    } catch (e) {
      debugPrint('getProfileCompletion error: $e');
    }
  }

}
