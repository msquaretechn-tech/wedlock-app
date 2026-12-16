import 'dart:convert';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/models/location_details_model.dart';
import '../../app/models/my_details_model.dart';
import '../../app/models/other_details_model.dart';
import '../../app/models/personalDetailsModel.dart';
import '../../app/models/qualification_details_Model.dart';
import '../../app/repository/form_repository.dart';
import '../../app/repository/my_details_repository.dart';
import '../../resources/data/location_data.dart';
import '../../resources/data/wedlock_visa_options.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/custom_date_picker.dart';
import '../../resources/widgets/custom_time_picker.dart';
import '../../utils/utils.dart';
import '../main/services/zego_servises.dart';
import '../onboarding/form/form_dropdown_list_wiget.dart';
import 'drop_down_controller.dart';

class FormsController extends GetxController {
  final _formRepository = FormRepository();
  final MyDetailsRepository _repository = MyDetailsRepository();

  final IncomeController incomeController = Get.put(IncomeController());
  final FormOccupationController formOccupationController = Get.put(FormOccupationController());
  final FormWorkingStatusController formWorkingStatusController = Get.put(FormWorkingStatusController());
  final FormQualificationController formQualificationController = Get.put(FormQualificationController());
  final FormCityzenController formCityzenController = Get.put(FormCityzenController());
  final FormVisaStatusController formVisaStatusController = Get.put(FormVisaStatusController());

  final CasteController casteController = Get.put(CasteController());
  final CommunityController communityController = Get.put(CommunityController());
  final ReligionController religionController = Get.put(ReligionController());
  final DatePickerController datePickerController = Get.put(DatePickerController());
  final TimePickerController timePickerController = Get.put(TimePickerController());
  final FormMaritalStatusController formMaritalStatusController = Get.put(FormMaritalStatusController());
  final FormNosOfChildrenController formNosOfChildrenController = Get.put(FormNosOfChildrenController());

  FirebaseAuth mAuth = FirebaseAuth.instance;
  final FirebaseDatabase _db = FirebaseDatabase.instance;
  final ZegoService zegoService = ZegoService();

  var firstNameController = TextEditingController().obs;
  var lastNameController = TextEditingController().obs;
  var displayNameController = TextEditingController().obs;
  var contactNumberController = TextEditingController().obs;
  var selectedDialCode = '+61'.obs;
  var aboutYourSelfController = TextEditingController().obs;

  var stateController = TextEditingController().obs;
  var countryController = TextEditingController().obs;

  var selectedCountry = ''.obs;
  var selectedState = ''.obs;
  var availableStates = <String>[].obs;

  void setCountry(String country) {
    selectedCountry.value = country;
    countryController.value.text = country;
    selectedState.value = '';
    stateController.value.text = '';
    availableStates.value = LocationData.getStatesForCountry(country);
  }

  void setStateValue(String state) {
    selectedState.value = state;
    stateController.value.text = state;
  }

  var placeOfBirthController = TextEditingController().obs;

  var myDetails = MyDetailsModel().obs;

  var images = <File>[].obs;
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    if (images.length >= 3) {
      Get.snackbar(
        'Limit Exceeded',
        'You can only upload up to 3 images.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      images.add(File(pickedFile.path));
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }

  var fieldError = ''.obs;
  var contactNumberError = "".obs;

  var isLoading = false.obs;

  void validateField(String value) {
    if (value.isEmpty) {
      fieldError.value = 'All fields are required';
    } else {
      fieldError.value = '';
    }
  }
  void validateContactNumber(String value) {
    final cleaned = value.trim().replaceAll(RegExp(r'[\s\-()]'), '');
    if (cleaned.isEmpty) {
      contactNumberError.value = 'Please enter your mobile number';
    } else if (!RegExp(r'^\+?\d{6,15}$').hasMatch(cleaned)) {
      contactNumberError.value =
          'Please enter a valid mobile number (e.g. 478648984)';
    } else {
      contactNumberError.value = '';
    }
  }

  void addPersonalDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? userId = mAuth.currentUser?.uid;

    String firstName = firstNameController.value.text.trim();
    String lastName = lastNameController.value.text.trim();
    String displayName = displayNameController.value.text.trim();
    String rawPhone = contactNumberController.value.text.trim().replaceAll(RegExp(r'[\s\-()]'), '');
    String contactNumber = '';
    if (rawPhone.isNotEmpty) {
      if (rawPhone.startsWith('+')) {
        contactNumber = rawPhone;
      } else {
        final national = rawPhone.replaceFirst(RegExp(r'^0+'), '');
        contactNumber = '${selectedDialCode.value}$national';
      }
    }
    String maritalStatus = formMaritalStatusController.selectedValue.value.toString();
    String numberOfChildren = formNosOfChildrenController.selectedValue.value.toString();
    String aboutYourSelf = aboutYourSelfController.value.text.trim();

    bool hasRequiredFields = firstName.isNotEmpty &&
        lastName.isNotEmpty &&
        displayName.isNotEmpty &&
        contactNumber.isNotEmpty &&
        maritalStatus.isNotEmpty &&
        numberOfChildren.isNotEmpty &&
        aboutYourSelf.isNotEmpty;

    if (!hasRequiredFields) {
      Utils.snackBar('Validation Error', 'Please fill out all required fields.');
      return;
    }

    isLoading.value = true;

    PersonalDetailsModel personalDetails = PersonalDetailsModel(
      firstName: firstName,
      lastName: lastName,
      displayName: displayName,
      contactNumber: contactNumber,
      maritalStatus: maritalStatus,
      numberOfChildren: numberOfChildren,
      aboutYourSelf: aboutYourSelf,
    );

    String personalDetailsJson = jsonEncode(personalDetails.toJson());
    try {
      final response = await _formRepository.addPersonalDetails(personalDetails);

      if (response['success'] == true) {
        await _db.ref('users').child(userId!).update({
          'firstName': response['personal']['firstName'],
          'lastName': response['personal']['lastName'],
          'displayName': response['personal']['displayName'],
        });

        await prefs.setBool("isPersonalFormFilled",true);
        await prefs.setString("displayName",response['personal']['displayName']);

        Get.toNamed(RouteName.qualificationDetailsFormScreen);
        Utils.snackBar('Success', response['message']);
      } else {
        Utils.snackBar('Error', 'Could not save your details. Please try again.');
      }
    } catch (error) {
      Utils.snackBar('Error', "Error storing data");
    } finally {
      isLoading.value = false;
    }
  }

  void addQualificationDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String qualification = formQualificationController.selectedValue.value;
    String workingStatus = formWorkingStatusController.selectedValue.value;
    String occupation = formOccupationController.selectedValue.value;
    String? income = incomeController.selectedValue.value;

    bool hasRequiredFields = qualification.isNotEmpty &&
        workingStatus.isNotEmpty &&
        occupation.isNotEmpty &&
        income != null && income.isNotEmpty;

    if (!hasRequiredFields) {
      Utils.snackBar('Validation Error', 'Please fill out all required fields.');
      return;
    }

    isLoading.value = true;

    QualificationDetailsModel qualificationDetails = QualificationDetailsModel(
      qualification: qualification,
      currentWorkingStatus: workingStatus,
      occupation: occupation,
      income: income,
    );

    String qualificationDetailsJson = jsonEncode(qualificationDetails.toJson());
    print("Sending details: $qualificationDetailsJson");

    try {
      final response = await _formRepository.addQualificationDetails(qualificationDetails);

      print('API response: $response');

      if (response['success'] == true) {
        await prefs.setBool("isQualificationFormFilled",true);
        Get.toNamed(RouteName.locationDetailsFormScreen);
        Utils.snackBar('Success', response['message']);
      } else {
        Utils.snackBar('Error', 'Could not save your qualifications. Please try again.');
      }
    } catch (error) {
      Utils.snackBar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void addLocationDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String citizenShip = formCityzenController.selectedValue.value;
    // Citizens of Australia / New Zealand don't see the visa field; save the
    // matching citizen status so the two fields can never disagree.
    String austrailanVisaStatus =
        visaStatusImpliedByCitizenship(citizenShip) ??
            formVisaStatusController.selectedValue.value;
    String state = selectedState.value.isNotEmpty ? selectedState.value : stateController.value.text.trim();
    String country = selectedCountry.value.isNotEmpty ? selectedCountry.value : countryController.value.text.trim();

    bool hasRequiredFields = citizenShip.isNotEmpty &&
        austrailanVisaStatus.isNotEmpty &&
        state.isNotEmpty &&
        country.isNotEmpty;

    if (!hasRequiredFields) {
      Utils.snackBar('Validation Error', 'Please fill out all required fields.');
      return;
    }

    isLoading.value = true;

    LocationDetailsModel locationDetails = LocationDetailsModel(
      citizenShip: citizenShip,
      austrailanVisaStatus: austrailanVisaStatus,
      state: state,
      country: country,
    );

    String detailsJson = jsonEncode(locationDetails.toJson());
    print("Sending details: $detailsJson");

    try {
      final response = await _formRepository.addLocationDetails(locationDetails);

      print('API response: $response');

      if (response['success'] == true) {
        await prefs.setBool("isLocationFormFilled",true);
        Get.toNamed(RouteName.uploadPhotoScreen);
        Utils.snackBar('Success', response['message']);
      } else {
        Utils.snackBar('Error', 'Could not save your location. Please try again.');
      }
    } catch (error) {
      Utils.snackBar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void addOtherDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userType = prefs.getString("userType")??" ";

    String caste = casteController.selectedValue.value.toString();
    String community = communityController.selectedValue.value.toString();
    String? dateOfBirth = datePickerController.selectedDate.value.toString();
    String? timeOfBirth = timePickerController.selectedTime.value.toString();
    String religion = religionController.selectedValue.value.toString();
    String placeOfBirth = placeOfBirthController.value.text.trim();

    bool hasRequiredFields = caste.isNotEmpty &&
        community.isNotEmpty &&
        dateOfBirth != null && dateOfBirth.isNotEmpty &&
        timeOfBirth != null && timeOfBirth.isNotEmpty &&
        religion.isNotEmpty &&
        placeOfBirth.isNotEmpty;

    if (!hasRequiredFields) {
      Utils.snackBar('Validation Error', 'Please fill out all required fields.');
      return;
    }

    isLoading.value = true;

    OtherDetailsModel otherDetails = OtherDetailsModel(
      caste: caste,
      community: community,
      dateOfBirth: dateOfBirth,
      timeOfBirth: timeOfBirth,
      religion: religion,
      placeOfBirth: placeOfBirth,
    );

    String detailsJson = jsonEncode(otherDetails.toJson());
    print("Sending details: $detailsJson");

    try {
      final response = await _formRepository.addOtherDetails(otherDetails);

      print('API response: $response');

      if (response['success'] == true) {
        await prefs.setBool("isOtherFormFilled",true);
        Get.offAllNamed(RouteName.mainScreen);
        Utils.snackBar('Success', response['message']);
      } else {
        Utils.snackBar('Error', 'Could not save your answers. Please try again.');
      }
    } catch (error) {
      Utils.snackBar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void createAndUpdateProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? userId = mAuth.currentUser?.uid;

    if (images.isEmpty) {
      Utils.snackBar('Validation Error', 'No images selected to upload.');
      isLoading.value = false;
    } else {
      isLoading.value = true;

      try {
        final response = await _formRepository.uploadProfileImages(images.toList());
        print(response.toString());

        if (response['success'] == true) {

          final imageUrl = response['imageUploadData']['image'][0];

          await _db.ref('users').child(userId!).update({
            'profilePic': imageUrl,
          });

          await prefs.setBool("isImageFormFilled", true);
          await prefs.setString("profilePic",imageUrl);

          Get.offNamed(RouteName.finalUploadFormScreen);
        } else {
          Utils.snackBar('Error', 'Could not upload your photos. Please try again.');
        }
      } catch (error) {
        Utils.snackBar('Error', error.toString());
      } finally {
        isLoading.value = false;
      }
    }
  }


  @override
  void onClose() {
    super.onClose();
  }
}
