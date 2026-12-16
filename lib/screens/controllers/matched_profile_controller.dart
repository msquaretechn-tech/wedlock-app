import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wedlock_application/screens/controllers/connectionController.dart';
import '../../../app/repository/profile_repository.dart';
import '../../../resources/routes/routes_name.dart';
import '../../../resources/strings/app_strings.dart';
import '../../app/models/my_connections_model.dart';
import '../../app/models/my_details_model.dart';
import '../../app/models/profile_card_model.dart';
import '../../app/repository/connectionRepository.dart';
import '../../utils/utils.dart';
import '../main/notification/send_notification.dart';

class MatchedProfileController extends GetxController {
  final ProfileRepository _repository = ProfileRepository();
  final _connectionRepository = ConnectionRepository();
  SendNotificationService notificationService = SendNotificationService();
  final ConnectionController connectionController =
  Get.put(ConnectionController());

  var errorMessage = ''.obs;
  var isLoading = true.obs;
  var isLoadingMore = false.obs;
  var profiles = <Profiles>[].obs;
  var page = 1;
  var pageSize = 20;
  var userDetails = MyDetailsModel().obs;
  var totalProfilesCount = 0.obs;

  RxList<String> discoverUserIds = <String>[].obs;
  RxList<String> connectionUserIds = <String>[].obs;
  RxList<String> favUserIds = <String>[].obs;

  var connectionStatus = ''.obs;
  var connectionType = ''.obs;
  var notifications = <Map>[].obs;
  var userType = "".obs;

  final allProfiles = <Profiles>[].obs;
  final connectedProfiles = <Profiles>[].obs;
  final newUserProfiles = <Profiles>[].obs;
  final favProfiles = <Profiles>[].obs;
  final discoverProfiles = <Profiles>[].obs;
  final allProfiles1 = <Profiles>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchMatchedProfiles();
    fetchAndCategorizeProfiles();
  }


  Future<void> fetchMatchedProfiles() async {
    isLoading.value = true;

    try {
      final response = await _repository.getMatchedProfiles(page: page, pageSize: pageSize);
      if (response != null) {
        ProfileMatchedModel matchedProfiles = ProfileMatchedModel.fromJson(response);
        if (matchedProfiles.success == true && matchedProfiles.profiles != null) {
          profiles.clear();

          List<Profiles> validProfiles = matchedProfiles.profiles!.where((profile) {
            return profile.displayName != null && profile.displayName!.isNotEmpty;
          }).toList();

          if (validProfiles.isNotEmpty) {
            profiles.addAll(validProfiles);
            totalProfilesCount.value = profiles.length;
          } else {
            errorMessage.value = 'No valid profiles found';
          }
        } else {
          errorMessage.value = AppStrings.noDataAvailable;
        }
      } else {
        errorMessage.value = 'No data available';
      }
    } catch (e) {
      final msg = e.toString();
      if (msg.contains('NotFoundException') || msg.contains('No matches found')) {
        profiles.clear();
        totalProfilesCount.value = 0;
        errorMessage.value = 'No matches yet';
      } else {
        errorMessage.value = 'We could not load this. Check your connection and try again.';
      }
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> loadMoreProfiles() async {
    if (isLoadingMore.value) return;

    isLoadingMore.value = true;
    page++;
    await fetchMatchedProfiles();
    isLoadingMore.value = false;
  }

  Future<void> getUserDetailsById(String userId, String fcmToken, String uid) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? MyId = pref.getString('userId');
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _repository.getUserById({"userId": userId});
      print("response getUserById :$response");

      if (response['success'] == true) {
        userDetails.value = MyDetailsModel.fromJson(response);

        MyDetailsModel detailsModel = MyDetailsModel.fromJson(response);
        if (detailsModel.data != null && detailsModel.data!.isNotEmpty) {
          Get.toNamed(RouteName.profileScreen,parameters: {
            'uid': uid,
            'fcmToken': fcmToken,
            'connectionUserId':userId,
            'userId':MyId!
          });
        } else {
          errorMessage.value = AppStrings.noDataAvailable;
        }
      } else {
        errorMessage.value = AppStrings.noDataAvailable;
      }
    } catch (e) {
      print("response getUserById :$e");
      errorMessage.value = 'We could not load this. Check your connection and try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAndCategorizeProfiles() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      try {
        final connectionResponse = await _connectionRepository.getMyConnection();
        if (connectionResponse != null) {
          MyConnections connections = MyConnections.fromJson(connectionResponse);
          if (connections.success == true) {
            connectionUserIds.value = connections.data
                    ?.map((data) => data.userId)
                    .whereType<String>()
                    .toList() ??
                [];
          }
        }
      } catch (e) {
        print('getMyConnection error: $e');
      }

      try {
        final favResponse = await _repository.getFavoritesProfileList();
        if (favResponse != null) {
          MyConnections favorites = MyConnections.fromJson(favResponse);
          if (favorites.success == true) {
            favUserIds.value = favorites.data
                    ?.map((data) => data.userId)
                    .whereType<String>()
                    .toList() ??
                [];
          }
        }
      } catch (e) {
        print('getFavoritesProfileList error: $e');
      }

      try {
        final discoverResponse = await _repository.getDiscoverProfileList();
        if (discoverResponse != null) {
          MyConnections discoverList = MyConnections.fromJson(discoverResponse);
          if (discoverList.success == true) {
            discoverUserIds.value = discoverList.data
                    ?.map((data) => data.userId)
                    .whereType<String>()
                    .toList() ??
                [];
          }
        }
      } catch (e) {
        print('getDiscoverProfileList error: $e');
      }

      // Fetch all profiles
      final profileResponse = await _repository.getMatchedProfiles(page: page, pageSize: pageSize);

      print('profileResponse-> ${profileResponse}');
      print('profileResponse-> ${profileResponse != null}');

      if (profileResponse != null) {
        ProfileMatchedModel matchedProfiles = ProfileMatchedModel.fromJson(profileResponse);

        print("matchedProfiles-> ${matchedProfiles.profiles}");

        if (matchedProfiles.success == true && matchedProfiles.profiles != null) {
          // Clear previous lists
          allProfiles.clear();
          connectedProfiles.clear();
          newUserProfiles.clear();
          favProfiles.clear();
          discoverProfiles.clear();


          // Categorize profiles
          for (var profile in matchedProfiles.profiles!) {
            // Add to all profiles
            allProfiles.add(profile);

            // Check if profile is in connections
            if (connectionUserIds.contains(profile.userId)) {
              connectedProfiles.add(profile);
            }
            else if(favUserIds.contains(profile.userId)){
              favProfiles.add(profile);
            }else if(discoverUserIds.contains(profile.userId)){
              discoverProfiles.add(profile);
            }

            else {
              newUserProfiles.add(profile);
            }
          }

          totalProfilesCount.value = allProfiles.length;
        } else {
          errorMessage.value = 'No matches yet';
          Utils.snackBar('Message', errorMessage.value);
        }
      } else {
        errorMessage.value = 'Failed to fetch matched profiles';
        Utils.snackBar('Message', errorMessage.value);
      }
    } catch (e) {
      print("profileResponse-> ${e}");
      final msg = e.toString();
      if (msg.contains('NotFoundException') || msg.contains('No matches found')) {
        allProfiles.clear();
        connectedProfiles.clear();
        newUserProfiles.clear();
        favProfiles.clear();
        discoverProfiles.clear();
        totalProfilesCount.value = 0;
        errorMessage.value = 'No matches yet';
      } else {
        errorMessage.value = 'We could not load your connections. Pull down to try again.';
        Utils.snackBar('Message', errorMessage.value);
      }
    } finally {
      isLoading.value = false;
    }
  }

  bool isFavorited(String userId) {
    return favUserIds.contains(userId);
  }

  Future<void> toggleFavorites(String userId) async {
    try {
      final response = await _repository.toggleFavorites({"favoritedUserId": userId});
      if (response['success'] == true) {
        if (favUserIds.contains(userId)) {
          favUserIds.remove(userId);
          favProfiles.removeWhere((profile) => profile.userId == userId);
        } else {
          favUserIds.add(userId);
          final profile = allProfiles.firstWhere((profile) => profile.userId == userId);
          if (profile != null) favProfiles.add(profile);
        }
        Utils.snackBar('Success', "Favourite profile updated");
      } else {
        errorMessage.value = response['message'];
        Utils.snackBar('Message', errorMessage.value);
      }
    } catch (e) {
      errorMessage.value = 'We could not load this. Check your connection and try again.';
      Utils.snackBar('Message', errorMessage.value);
    }
  }

  Future<void> getUserDetails(String userId) async {
    isLoading.value = true;

    try {
      final response = await _repository.getUserById({"userId": userId});
      if (response['success'] == true) {
        userDetails.value = MyDetailsModel.fromJson(response);

        MyDetailsModel detailsModel = MyDetailsModel.fromJson(response);
        if (detailsModel.data != null && detailsModel.data!.isNotEmpty) {
          userType =  userDetails.value.data?.first?.userType as RxString;

        } else {
          errorMessage.value = AppStrings.noDataAvailable;
        }
      } else {
        errorMessage.value = AppStrings.noDataAvailable;
      }
    } catch (e) {
      final msg = e.toString();
      if (msg.contains('NotFoundException') || msg.contains('No matches found')) {
        profiles.clear();
        totalProfilesCount.value = 0;
        errorMessage.value = 'No matches yet';
      } else {
        errorMessage.value = 'We could not load this. Check your connection and try again.';
      }
    } finally {
      isLoading.value = false;
    }
  }



}
