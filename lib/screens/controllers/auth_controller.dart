import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wedlock_application/resources/colors/app_color.dart';
import 'package:wedlock_application/screens/controllers/userType_Controller.dart';
import '../../app/models/fcm_token_model.dart';
import '../../app/models/my_details_model.dart';
import '../../app/repository/auth_repository.dart';
import '../../app/repository/my_details_repository.dart';
import '../../resources/strings/app_strings.dart';
import '../../resources/widgets/custom_textField.dart';
import '../../utils/utils.dart';
import '../../resources/routes/routes_name.dart';
import '../main/services/zego_servises.dart';
import '../main/services/web_call_listener.dart';

class AuthController extends GetxController {
  final UserTypeController userTypeController = Get.put(UserTypeController());
  final MyDetailsRepository _repository = MyDetailsRepository();
  final ZegoService zegoService = ZegoService();
  final _authRepository = AuthRepository();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  var oldPasswordController = TextEditingController();
  var oldPasswordError = ''.obs;

  FirebaseAuth mAuth = FirebaseAuth.instance;
  final FirebaseDatabase _db = FirebaseDatabase.instance;

  var emailError = ''.obs;
  var passwordError = ''.obs;
  var fieldError = ''.obs;
  var confirmPasswordError = ''.obs;
  var contactNumberError = ''.obs;
  var isLoading = false.obs;
  var myDetails = MyDetailsModel().obs;
  var maskedPhone = ''.obs;
  var loginOtpController = TextEditingController();
  var isLoginOtpLoading = false.obs;

  void validateEmail(String value) {
    if (value.isEmpty) {
      emailError.value = 'Please enter your email';
    } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      emailError.value = 'Please enter a valid email';
    } else {
      emailError.value = '';
    }
  }

  void validateField(String value) {
    if (value.isEmpty) {
      fieldError.value = '';
    } else {
      fieldError.value = '';
    }
  }

  void validateContactNumber(String value) {
    final cleaned = value.trim().replaceAll(RegExp(r'[\s\-()]'), '');
    if (cleaned.isEmpty) {
      contactNumberError.value = 'Please enter your contact number';
    } else if (!RegExp(r'^\+?\d{7,15}$').hasMatch(cleaned)) {
      contactNumberError.value =
          'Please enter a valid mobile number (e.g. +61478648984)';
    } else {
      contactNumberError.value = '';
    }
  }

  void validatePassword(String value) {
    if (value.isEmpty) {
      passwordError.value = 'Please enter your password';
    } else if (value.length < 6) {
      passwordError.value = 'Password must be at least 6 characters';
    } else {
      passwordError.value = '';
    }
  }

  void validateConfirmPassword(String value) {
    if (value.isEmpty) {
      confirmPasswordError.value = 'Please confirm your password';
    } else if (value != passwordController.text) {
      confirmPasswordError.value = 'Passwords do not match';
    } else {
      confirmPasswordError.value = '';
    }
  }

  Future<bool> promptForReAuthentication(BuildContext context) async {
    final passwordController = TextEditingController();
    bool isAuthenticated = false;

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColor.secondaryColor,
          title: const Text(
            'Please re-authenticate before deleting your account .',
            style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white,),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                isPassword: true,
                height: 50,
                hintText: AppStrings.password,
                isMultiline: false,
                controller: passwordController,
                errorText: passwordError,
                validator: (value) => validatePassword(value),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('Cancel',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16),),
            ),
            TextButton(
              onPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                String? email = prefs.getString('email');

                try {
                  User? user = mAuth.currentUser;

                  AuthCredential credential = EmailAuthProvider.credential(
                    email: email!,
                    password: passwordController.text,
                  );

                  await user!.reauthenticateWithCredential(credential);
                  isAuthenticated = true;
                  Navigator.of(context).pop();
                } catch (e) {
                  Utils.snackBar("Error", "Re-authentication failed: $e");
                }
              },
              child: const Text('Re-authenticate',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16),),
            ),
          ],
        );
      },
    );

    return isAuthenticated;
  }

  void clearField() {
    emailController.clear();
    passwordController.clear();
    loginOtpController.clear();
  }

  Future<void> sendOtp() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    final email = emailController.text;
    validateEmail(email);

    if (emailError.value.isNotEmpty) {
      Utils.snackBar(
        'Message',
        emailError.value,
      );
      return;
    }

    isLoading.value = true;
    try {
      final response = await _authRepository.sendOTP({'email': email});

      if (response['success'] == true) {
        String token = response['activationToken'];
        await prefs.setString("activationToken", token);
        Get.toNamed(RouteName.OtpScreen);
        //Get.toNamed(RouteName.setPasswordScreen);

        Utils.snackBar("Success", response['message']);
      } else {
        final rawMsg = (response['message'] ?? '').toString().toLowerCase();
        final code = (response['code'] ?? '').toString().toUpperCase();
        if (code == 'USER_EXISTS' ||
            rawMsg.contains('already registered') ||
            rawMsg.contains('already exists')) {
          Utils.snackBar(
            'Account exists',
            'That email address already has a Wedlock account. Please log in.',
          );
        } else {
          Utils.snackBar(
            'Message',
            'We could not send the code. Check the address and try again.',
          );
        }
      }
    } catch (e) {
      debugPrint('sendOtp error: $e');
      Utils.snackBar(
        'Error',
        'We could not send the code. Check the address and try again.',
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtp(String otp) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('activationToken');

    isLoading.value = true;
    try {
      final response = await _authRepository
          .verifyOTP({'activationCode': otp, 'activationToken': token});

      if (response['success'] == true) {
        await prefs.setString("activationToken", response['token']);
        Get.toNamed(RouteName.setPasswordScreen);
        Utils.snackBar(
          "Success",
          response['message'],
        );
      } else {
        Utils.snackBar(
          "Message",
          response['message'],
        );
      }
    } catch (e) {
      Utils.snackBar(
          "Error", "That code is not right. Check it and try again.");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> setPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? selectedAnswerJson = prefs.getString('selectedAnswers');
    String? token = prefs.getString('activationToken');
    String? fcmToken = prefs.getString('fcmToken');

    List<Map<String, dynamic>> selectedAnswers = [];
    if (selectedAnswerJson != null) {
      List<dynamic> decodedList = jsonDecode(selectedAnswerJson);
      selectedAnswers = List<Map<String, dynamic>>.from(decodedList);
    }

    validatePassword(passwordController.text);
    validateConfirmPassword(confirmPasswordController.text);

    if (passwordError.value.isNotEmpty ||
        confirmPasswordError.value.isNotEmpty) {
      Utils.snackBar(
        'Error',
        'Please correct the errors before proceeding.',
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await _authRepository.setOTP({
        'password': passwordController.text,
        'token': token,
        'answer': selectedAnswers
      });

      if (response['success'] == true) {
        // Create user with Firebase Authentication
        UserCredential userCredential =
            await mAuth.createUserWithEmailAndPassword(
          email: response['user']['email'],
          password: passwordController.value.text.toString(),
        );

        // Get the Firebase user
        User? user = userCredential.user;

        if (user != null) {
          // Save user information in Firebase Realtime Database
          await _db.ref('users').child(user.uid).set({
            'email': user.email,
            'userId': response['user']['userId'],
            'firstName': "",
            "lastName": "",
            "displayName": "",
            "profilePic": "",
            "fcmToken": fcmToken,
            'createdAt': DateTime.now().toIso8601String(),
          });

          // Store tokens and user information in SharedPreferences
          prefs.remove("activationToken");
          prefs.setString("token", response['accessToken']);
          prefs.setString("refreshToken", response['refreshToken']);
          prefs.setBool(
              "isPersonalFormFilled", response['user']['isPersonalFormFilled']);
          prefs.setBool("isQualificationFormFilled",
              response['user']['isQualificationFormFilled']);
          prefs.setBool(
              "isLocationFormFilled", response['user']['isLocationFormFilled']);
          prefs.setBool(
              "isOtherFormFilled", response['user']['isOtherFormFilled']);
          prefs.setBool(
              "isImageFormFilled", response['user']['isImageFormFilled']);
          prefs.setString("userId", response['user']['userId']);
          await prefs.setString("email", response['user']['email']);

          // Navigate to the next screen
          Get.offAllNamed(RouteName.personalDetailsFormScreen);

          Utils.snackBar(
            "Success",
            response['message'],
          );
        }
      } else {
        Utils.snackBar(
          "Error",
          response['message'],
        );
      }
    } catch (e) {
      Utils.snackBar(
          "Error", "That code is not right. Check it and try again.");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    validateEmail(email);
    validatePassword(password);

    if (email.isEmpty || password.isEmpty) {
      Utils.snackBar("Warning", "Enter Email and password");
      return;
    }

    if (emailError.value.isNotEmpty) {
      Utils.snackBar("Warning", emailError.value);
      return;
    }

    if (passwordError.value.isNotEmpty) {
      Utils.snackBar("Warning", passwordError.value);
      return;
    }

    isLoading.value = true;
    try {
      final response =
          await _authRepository.login({'email': email, 'password': password});
      if (response != null && response['success'] == true) {
        if (response['otpRequired'] == true) {
          maskedPhone.value = response['maskedPhone']?.toString() ?? '';
          loginOtpController.clear();
          Get.toNamed(RouteName.loginOtpScreen);
          Utils.snackBar(
              "Code Sent", response['message'] ?? "We have sent a new 6-digit code.");
          return;
        }

        // Direct login if otpRequired is false
        await _completeLoginSuccess(response, email, password);
      } else {
        final rawMsg = response?['message']?.toString() ?? '';
        final friendlyMsg = rawMsg.contains('INVALID_LOGIN_CREDENTIALS') ||
                rawMsg.isEmpty
            ? "That email address or password is not right."
            : rawMsg;
        Utils.snackBar("Message", friendlyMsg);
      }
    } catch (e) {
      Utils.snackBar("Error", "We could not sign you in.");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyLoginOtp(String otp) async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (otp.isEmpty || otp.length < 6) {
      Utils.snackBar("Warning", "Enter the 6-digit code");
      return;
    }

    isLoginOtpLoading.value = true;
    try {
      final response = await _authRepository.verifyLoginOtp({
        'email': email,
        'password': password,
        'otp': otp.trim(),
      });

      if (response != null && response['success'] == true) {
        await _completeLoginSuccess(response, email, password);
      } else {
        Utils.snackBar("Message", response?['message'] ?? "Invalid OTP code");
      }
    } catch (e) {
      Utils.snackBar("Error", "That code is not right. Check it and try again.");
    } finally {
      isLoginOtpLoading.value = false;
    }
  }

  Future<bool> resendLoginOtp() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    isLoginOtpLoading.value = true;
    try {
      final response = await _authRepository.login({
        'email': email,
        'password': password,
      });

      if (response != null && response['success'] == true) {
        if (response['maskedPhone'] != null) {
          maskedPhone.value = response['maskedPhone'].toString();
        }
        Utils.snackBar("Code Sent", response['message'] ?? "We have sent a new 6-digit code.");
        return true;
      } else {
        Utils.snackBar(
          "Message",
          response?['message'] ??
              "We could not send a new code. Please try again.",
        );
        return false;
      }
    } catch (e) {
      Utils.snackBar(
        "Error",
        "We could not send a new code. Please try again.",
      );
      return false;
    } finally {
      isLoginOtpLoading.value = false;
    }
  }

  Future<void> _completeLoginSuccess(
      dynamic response, String email, String password) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? fcmToken = prefs.getString('fcmToken');

    var user = response['user'] ?? {};
    var form1 = user['isPersonalFormFilled'] ?? false;
    var form2 = user['isQualificationFormFilled'] ?? false;
    var form3 = user['isLocationFormFilled'] ?? false;
    var form4 = user['isImageFormFilled'] ?? false;
    var form5 = user['isOtherFormFilled'] ?? false;

    String token = response['accessToken'] ?? '';
    String refreshToken = response['refreshToken'] ?? '';

    await prefs.setString("token", token);
    await prefs.setString("refreshToken", refreshToken);
    await prefs.setBool("isPersonalFormFilled", form1 == true);
    await prefs.setBool("isQualificationFormFilled", form2 == true);
    await prefs.setBool("isLocationFormFilled", form3 == true);
    await prefs.setBool("isImageFormFilled", form4 == true);
    await prefs.setBool("isOtherFormFilled", form5 == true);

    if (user['userId'] != null) {
      await prefs.setString("userId", user['userId'].toString());
    }
    if (user['usertype'] != null) {
      await prefs.setString("userType", user['usertype'].toString());
      userTypeController.userType.value = user['usertype'].toString();
    }
    if (user['email'] != null) {
      await prefs.setString("email", user['email'].toString());
    }

    // Try Firebase Authentication (non-blocking)
    try {
      final value = await mAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (value.user != null && fcmToken != null) {
        await _db.ref('users').child(value.user!.uid).update({
          'fcmToken': fcmToken,
        });
      }
    } catch (firebaseError) {
      debugPrint("Firebase sign-in error (non-fatal): $firebaseError");
    }

    try {
      await updateFcmToken();
    } catch (_) {}

    // Check onboarding steps
    if (!form1) {
      Get.offAllNamed(RouteName.personalDetailsFormScreen);
    } else if (!form2) {
      Get.offAllNamed(RouteName.qualificationDetailsFormScreen);
    } else if (!form3) {
      Get.offAllNamed(RouteName.locationDetailsFormScreen);
    } else if (!form4) {
      Get.offAllNamed(RouteName.uploadPhotoScreen);
    } else if (!form5) {
      Get.offAllNamed(RouteName.finalUploadFormScreen);
    } else {
      Get.offAllNamed(RouteName.mainScreen);
    }

    emailController.clear();
    passwordController.clear();
    loginOtpController.clear();
    Utils.snackBar("Success", response['message'] ?? "Signed in");
  }

  Future<void> forgotPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    final email = emailController.text;
    validateEmail(email);
    if (emailError.value.isNotEmpty) {
      Get.snackbar(
        'Error',
        emailError.value,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    try {
      final response = await _authRepository.forgotPassword({'email': email});

      if (response['success'] == true) {
        String token = response['activationToken'];
        await prefs.setString("activationToken", token);
        Get.toNamed(RouteName.resetOtpVerificationScreen);
        Utils.snackBar("Success", response['message']);
      } else {
        Utils.snackBar("Error", response['message']);
      }
    } catch (e) {
      Utils.snackBar(
          "Error", "That code is not right. Check it and try again.");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtpForForgotPassword(String otp) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('activationToken');

    isLoading.value = true;
    try {
      final response = await _authRepository.verifyOTPForForgotPassword(
          {'activationCode': otp, 'activationToken': token});

      if (response['success'] == true) {
        await prefs.setString("activationToken", response['token']);
        Get.offNamed(RouteName.changePasswordScreen);
        Utils.snackBar("Success", response['message']);
      } else {
        Utils.snackBar("Failed", response['message']);
      }
    } catch (e) {
      Utils.snackBar("Message","");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resetPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('activationToken');

    validatePassword(passwordController.text);
    validateConfirmPassword(confirmPasswordController.text);

    if (passwordError.value.isNotEmpty ||
        confirmPasswordError.value.isNotEmpty) {
      // Say what is wrong (e.g. "Passwords do not match").
      Utils.snackBar(
        'Message',
        passwordError.value.isNotEmpty
            ? passwordError.value
            : confirmPasswordError.value,
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await _authRepository.resetPassword({
        'password': passwordController.text,
        'token': token,
      });

      if (response['success'] == true) {
        await prefs.remove("activationToken");
        await prefs.setString("token", response['accessToken']);
        await prefs.setString("refreshToken", response['refreshToken']);

        Get.offNamed(RouteName.loginScreen);
        Utils.snackBar("Success", response['message']);
      } else {
        Utils.snackBar("Message", response['message']);
      }
    } catch (e) {
      Utils.snackBar(
          "Error", "That code is not right. Check it and try again.");
    } finally {
      isLoading.value = false;
    }
  }

  /// Change password for a signed-in user: POST /api/v1/user/change-password
  Future<void> changePassword() async {
    oldPasswordError.value = oldPasswordController.text.isEmpty
        ? 'Please enter your current password'
        : '';
    validatePassword(passwordController.text);
    validateConfirmPassword(confirmPasswordController.text);

    final error = oldPasswordError.value.isNotEmpty
        ? oldPasswordError.value
        : passwordError.value.isNotEmpty
            ? passwordError.value
            : confirmPasswordError.value;
    if (error.isNotEmpty) {
      Utils.snackBar('Message', error);
      return;
    }
    if (passwordController.text == oldPasswordController.text) {
      Utils.snackBar(
          'Message', 'New password must be different from the current one');
      return;
    }

    isLoading.value = true;
    try {
      final response = await _authRepository.changePassword({
        'oldPassword': oldPasswordController.text,
        'newPassword': passwordController.text,
      });

      if (response != null && response['success'] == false) {
        Utils.snackBar('Error', response['message'] ?? 'Could not change password');
        return;
      }

      oldPasswordController.clear();
      passwordController.clear();
      confirmPasswordController.clear();
      Get.back();
      Utils.snackBar(
          'Success', response?['message'] ?? 'Password changed successfully');
    } catch (e) {
      Utils.snackBar('Error',
          'Could not change password. Check your current password and try again.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('email');
    await prefs.remove('token');
    await prefs.remove('refreshToken');
    await prefs.remove('currentPageIndex');
    await prefs.remove('userId');
    await prefs.remove('selectedAnswers');
    await prefs.remove('displayName');
    await prefs.remove('profilePic');
    await prefs.remove('totalCallDuration');
    await prefs.remove('userType');

    // Stop this phone receiving calls meant for the user who just logged out.
    try {
      await ZegoUIKitPrebuiltCallInvitationService().uninit();
    } catch (e) {
      debugPrint('Zego uninit on logout failed: $e');
    }
    await WebCallListener.instance.stop();

    //await mAuth.signOut();

    Get.offAllNamed(RouteName.loginScreen);
  }

  Future<void> createAndUpdateFcmToken(bool status) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? fcmToken = pref.getString('fcmToken');
    isLoading.value = true;

    final String? userId = mAuth.currentUser?.uid;

    FcmTokenModel fcmTokenModel =
        FcmTokenModel(fcmToken: fcmToken, uId: userId, userStatus: status.toString());

    try {
      final response =
          await _authRepository.createAndUpdatesFcmToken(fcmTokenModel);
      isLoading.value = false;
      if (response['success'] == true) {
      }
    } catch (error) {
      isLoading.value = false;
    }
  }

  Future<void> deleteMyAccount1(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isLoading.value = true;

    User? user = mAuth.currentUser;
    if (user != null) {
      bool isAuthenticated = await promptForReAuthentication(context);
      if (isAuthenticated) {
        try {
          await _db.ref('users').child(user.uid).remove();
          await user.delete();
          final response = await _authRepository.deleteMyAccount();

          if (response['success'] == true) {
            await prefs.remove("activationToken");
            await prefs.remove('token');
            await prefs.remove('refreshToken');
            await prefs.remove('currentPageIndex');
            await prefs.remove('userId');
            await prefs.remove('selectedAnswers');
            await prefs.remove('displayName');
            await prefs.remove('profilePic');
            await prefs.remove('userType');
            await prefs.remove('email');
            await prefs.remove('totalCallDuration');

            await mAuth.signOut();
            Get.offAllNamed(RouteName.loginScreen);
            Utils.snackBar("Success", response['message']);
          } else {
            Utils.snackBar("Error", response['message']);
          }
        } catch (e) {
          Utils.snackBar("Error", "An error occurred: $e");
        } finally {
          isLoading.value = false;
        }
      } else {
        Utils.snackBar("Error", "Re-authentication was not successful.");
        isLoading.value = false;
        return;
      }
    } else {
      Utils.snackBar("Error", "No user is currently logged in.");
      isLoading.value = false;
    }
  }

  Future<void> deleteMyAccount(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isLoading.value = true;

    try {

      final response = await _authRepository.deleteMyAccount();

      if (response['success'] == true) {
        await prefs.remove("activationToken");
        await prefs.remove('token');
        await prefs.remove('refreshToken');
        await prefs.remove('currentPageIndex');
        await prefs.remove('userId');
        await prefs.remove('selectedAnswers');
        await prefs.remove('displayName');
        await prefs.remove('profilePic');
        await prefs.remove('userType');
        await prefs.remove('email');
        Get.offAllNamed(RouteName.loginScreen);
        Utils.snackBar("Success", response['message']);
      } else {
        Utils.snackBar("Message", response['message']);
      }
    } catch (e) {
      Utils.snackBar("Error", "An error occurred: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateFcmToken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? fcmToken = pref.getString('fcmToken');
    isLoading.value = true;

    final String? userId = mAuth.currentUser?.uid;

    FcmTokenModel fcmTokenModel =
    FcmTokenModel(fcmToken: fcmToken, uId: userId, userStatus: 'false');

    try {
      final response =
      await _authRepository.createAndUpdatesFcmToken(fcmTokenModel);
      isLoading.value = false;
      if (response['success'] == true) {
      }
    } catch (error) {
      isLoading.value = false;
    }
  }

}
