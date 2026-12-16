import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/repository/plan_and_subscription_repository.dart';
import '../../app/models/plan_details_model.dart';
import '../../app/models/billing_info_model.dart' as billing;
import '../../app/models/subscription_history_model.dart' as subscriptionHistoryModel;

class PanAndSubscriptionController extends GetxController {
  final PlanAndSubscriptionRepository _repository = PlanAndSubscriptionRepository();
  var isYearly = true.obs;
  var isMonthly = true.obs;
  var selectedDurationIndex = 0.obs; // 0: Monthly (1 month), 1: 3 Months, 2: 6 Months, 3: 12 Months
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var subscriptionPlans = <Data>[].obs;
  var billingInfo = billing.BillingInfoModel().obs;
  var subscriptionHistory = <subscriptionHistoryModel.Data>[].obs;

  @override
  void onInit() {
    super.onInit();
    getAllPlans();
    getBillingInfo();
    getSubscriptionHistory();
  }

  void togglePlan(int index) {
    selectedDurationIndex.value = index;
    isMonthly.value = index == 0;
    isYearly.value = index == 3;
  }

  int get selectedDurationInMonths {
    switch (selectedDurationIndex.value) {
      case 0:
        return 1;
      case 1:
        return 3;
      case 2:
        return 6;
      case 3:
        return 12;
      default:
        return 1;
    }
  }

  List<Data> getFilteredPlans() {
    int targetMonths = selectedDurationInMonths;

    var apiPlans = subscriptionPlans.where((plan) {
      if (plan.durationInMonths != null) {
        return plan.durationInMonths == targetMonths;
      }
      String type = (plan.planType ?? '').toLowerCase();
      if (targetMonths == 1) {
        return type == 'monthly' ||
            (type.contains('month') &&
                !type.contains('3') &&
                !type.contains('6') &&
                !type.contains('12'));
      } else if (targetMonths == 3) {
        return type.contains('3');
      } else if (targetMonths == 6) {
        return type.contains('6');
      } else if (targetMonths == 12) {
        return type.contains('12') || type == 'yearly';
      }
      return false;
    }).toList();

    Data? premiumPlan;
    Data? exclusivePlan;

    for (var p in apiPlans) {
      if (p.planName?.toLowerCase() == "premium") {
        premiumPlan = p;
      } else if (p.planName?.toLowerCase() == "exclusive") {
        exclusivePlan = p;
      }
    }

    // Default plans if not present in API
    var defaults = getDefaultPlansForDuration(targetMonths);
    premiumPlan ??= defaults.firstWhereOrNull((p) => p.planName == "Premium");
    exclusivePlan ??= defaults.firstWhereOrNull((p) => p.planName == "Exclusive");

    List<Data> result = [];
    if (premiumPlan != null) result.add(premiumPlan);
    if (exclusivePlan != null) result.add(exclusivePlan);

    return result;
  }

  List<Data> getDefaultPlansForDuration(int months) {
    String premiumPrice;
    String exclusivePrice;

    switch (months) {
      case 1:
        premiumPrice = "14.99";
        exclusivePrice = "29.99";
        break;
      case 3:
        premiumPrice = "39.99";
        exclusivePrice = "79.99";
        break;
      case 6:
        premiumPrice = "69.99";
        exclusivePrice = "139.99";
        break;
      case 12:
        premiumPrice = "99.99";
        exclusivePrice = "199.99";
        break;
      default:
        premiumPrice = "14.99";
        exclusivePrice = "29.99";
    }

    String planTypeLabel = months == 1
        ? "Monthly"
        : months == 12
            ? "12 Months"
            : "$months Months";

    return [
      Data(
        id: "premium_$months",
        planName: "Premium",
        price: premiumPrice,
        durationInMonths: months,
        description:
            "See full profiles and photos, send connection requests and chat with your matches.",
        planType: planTypeLabel,
        featureList: [
          "Send unlimited messages",
          "Audio and video calling",
          "View profiles in full",
          "Advanced search filters",
        ],
      ),
      Data(
        id: "exclusive_$months",
        planName: "Exclusive",
        price: exclusivePrice,
        durationInMonths: months,
        description:
            "Introductions made by a person, and priority placement in searches. Entry is by criteria.",
        planType: planTypeLabel,
        featureList: [
          "All Premium features included",
          "Priority in searches",
          "Receive suggested matches",
          "Priority customer support",
        ],
      ),
    ];
  }

  Future<void> getAllPlans() async {
    isLoading.value = true;
    try {
      final response = await _repository.getAllPlans();

      print("all plans: $response");

      if (response['success'] == true) {
        final planDetails = PlanDetailsModel.fromJson(response);
        if (planDetails.success == true && planDetails.data != null && planDetails.data!.isNotEmpty) {
          subscriptionPlans.value = planDetails.data!;
        } else {
          subscriptionPlans.value = [
            ...getDefaultPlansForDuration(1),
            ...getDefaultPlansForDuration(3),
            ...getDefaultPlansForDuration(6),
            ...getDefaultPlansForDuration(12),
          ];
        }
      } else {
        subscriptionPlans.value = [
          ...getDefaultPlansForDuration(1),
          ...getDefaultPlansForDuration(3),
          ...getDefaultPlansForDuration(6),
          ...getDefaultPlansForDuration(12),
        ];
      }
    } catch (e) {
      subscriptionPlans.value = [
        ...getDefaultPlansForDuration(1),
        ...getDefaultPlansForDuration(3),
        ...getDefaultPlansForDuration(6),
        ...getDefaultPlansForDuration(12),
      ];
      errorMessage.value = 'We could not load this. Check your connection and try again.: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<Map<String, dynamic>?> createCheckoutSession(String planId, String paymentMethod) async {
    isLoading.value = true;
    try {
      final response = await _repository.createCheckoutSession({
        "planID": planId,
        "paymentMethod": paymentMethod,
      });

      print("response check: $response");

      if (response['success'] == true) {
        print("api hitted");
        return response;
      }
    } catch (e) {
      errorMessage.value = 'We could not load this. Check your connection and try again.: $e';
    } finally {
      isLoading.value = false;
    }
    return null;
  }

  Future<void> handlePaymentProcess(String paymentSucessId , String planId ) async {
    isLoading.value = true;
    try {
      final response = await _repository.handlePaymentSuccess({
        "paymentSucessId":paymentSucessId,
        "planId": planId
      });

       print("payment response check: $response");

      if (response['success'] == true) {
        print("api hitted for payment success");

      }
    } catch (e) {
      errorMessage.value = 'We could not load this. Check your connection and try again.: $e';
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> changeUserType(String planName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if(planName == "Exclusive"){
      await prefs.setString("userType","Exclusive");
    }else if(planName == "Premium"){
      await prefs.setString("userType","Premium");
    }else{
      await prefs.setString("userType","Standard");
    }

  }


  Future<void> getBillingInfo() async {
    isLoading.value = true;
    try {
      final response = await _repository.getBillingInfo();

      print("All subscription details: $response");

      if (response['success'] == true) {
        billingInfo.value = billing.BillingInfoModel.fromJson(response);

        errorMessage.value = '';
      } else {
        errorMessage.value = response['message'] ?? 'Could not load your plan details. Please try again.';
      }
    } catch (e) {
      errorMessage.value = 'We could not load this. Check your connection and try again.: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> getSubscriptionHistory() async {
    errorMessage.value = '';
    try {
      final response = await _repository.getSubscriptionHistory();
      print("Subscription history: $response");

      if (response['success'] == true) {
        final history = subscriptionHistoryModel.SubscriptionHistoryModel.fromJson(response);
        if (history.success == true && history.data != null) {
          subscriptionHistory.value = history.data!;
          return true;
        } else {
          errorMessage.value = history.message ?? 'No subscription history available';
        }
      }
    } catch (e) {
      errorMessage.value = 'Could not load your payment history. Please try again. $e';
    } finally {
    }
    return false;
  }

  Future<Map<String, dynamic>> verifyApplePurchase({
    required String planId,
    required String productId,
    required String transactionId,
    required String receiptData,
  }) async {
    try {
      final response = await _repository.verifyApplePurchase({
        'planId': planId,
        'productId': productId,
        'transactionId': transactionId,
        'receiptData': receiptData,
      });
      if (response is Map<String, dynamic>) return response;
      if (response is Map) return Map<String, dynamic>.from(response);
      return {'success': false, 'message': 'Unexpected server response.'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> verifyGooglePurchase({
    required String planId,
    required String productId,
    required String purchaseToken,
  }) async {
    try {
      final response = await _repository.verifyGooglePurchase({
        'planId': planId,
        'productId': productId,
        'purchaseToken': purchaseToken,
      });
      if (response is Map<String, dynamic>) return response;
      if (response is Map) return Map<String, dynamic>.from(response);
      return {'success': false, 'message': 'Unexpected server response.'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
