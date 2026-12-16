import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

import '../../../resources/routes/routes_name.dart';
import '../../../utils/utils.dart';
import '../../controllers/plan_and_subscription_controller.dart';

class IapService {
  IapService._();
  static final IapService instance = IapService._();

  static const String termsUrl = 'https://wedlock.com.au/terms-and-conditions';
  static const String privacyUrl = 'https://wedlock.com.au/privacy-policy';

  static const Map<String, String> _productIds = {
    'premium_1': 'com.wedlock.wedlock.premium.term1m',
    'premium_3': 'com.wedlock.wedlock.premium.term3m',
    'premium_6': 'com.wedlock.wedlock.premium.term6m',
    'premium_12': 'com.wedlock.wedlock.premium.term12m',
    'exclusive_1': 'com.wedlock.wedlock.exclusive.term1m',
    'exclusive_3': 'com.wedlock.wedlock.exclusive.term3m',
    'exclusive_6': 'com.wedlock.wedlock.exclusive.term6m',
    'exclusive_12': 'com.wedlock.wedlock.exclusive.term12m',
  };

  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  final Map<String, dynamic> _pendingPlans = {};
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized || kIsWeb) return;
    _initialized = true;
    _subscription = _iap.purchaseStream.listen(
      _onPurchaseUpdate,
      onError: (Object error) {
        Utils.snackBar('Purchase Error', 'Store connection failed. Please try again.');
      },
    );
  }

  void dispose() {
    _subscription?.cancel();
    _subscription = null;
    _initialized = false;
  }

  String productIdFor(dynamic plan) {
    final appleId = (plan?.appleProductId ?? '').toString().trim();
    if (appleId.isNotEmpty) return appleId;

    final name = (plan?.planName ?? '').toString().trim().toLowerCase();
    final months = plan?.durationInMonths ?? 1;
    final key = '${name}_$months';
    return _productIds[key] ?? '';
  }

  Future<void> buy(dynamic plan) async {
    await init();
    final available = await _iap.isAvailable();
    if (!available) {
      Utils.snackBar('Store Unavailable', 'In-app purchases are not available on this device.');
      return;
    }

    final productId = productIdFor(plan);
    if (productId.isEmpty) {
      Utils.snackBar('Unavailable', 'This plan is not configured for store purchase yet.');
      return;
    }

    final response = await _iap.queryProductDetails({productId});
    if (response.error != null || response.productDetails.isEmpty) {
      Utils.snackBar(
        'Store Error',
        'Could not load this plan from the store. Please try again.',
      );
      return;
    }

    _pendingPlans[productId] = plan;
    final purchaseParam = PurchaseParam(
      productDetails: response.productDetails.first,
    );
    await _iap.buyConsumable(
      purchaseParam: purchaseParam,
      autoConsume: false,
    );
  }

  Future<void> restore() async {
    await init();
    final available = await _iap.isAvailable();
    if (!available) {
      Utils.snackBar('Store Unavailable', 'In-app purchases are not available on this device.');
      return;
    }
    await _iap.restorePurchases();
    Utils.snackBar('Restore Purchases', 'Checking for any unfinished purchases...');
  }

  Future<void> _onPurchaseUpdate(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      switch (purchase.status) {
        case PurchaseStatus.pending:
          break;
        case PurchaseStatus.error:
          Utils.snackBar(
            'Purchase Failed',
            purchase.error?.message ?? 'Your purchase could not be completed.',
          );
          if (purchase.pendingCompletePurchase) {
            await _iap.completePurchase(purchase);
          }
          break;
        case PurchaseStatus.canceled:
          Utils.snackBar('Cancelled', 'Purchase was cancelled.');
          if (purchase.pendingCompletePurchase) {
            await _iap.completePurchase(purchase);
          }
          break;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await _verifyAndComplete(purchase);
          break;
      }
    }
  }

  Future<void> _verifyAndComplete(PurchaseDetails purchase) async {
    final controller = Get.isRegistered<PanAndSubscriptionController>()
        ? Get.find<PanAndSubscriptionController>()
        : Get.put(PanAndSubscriptionController());

    final plan = _pendingPlans[purchase.productID] ??
        controller.subscriptionPlans.firstWhereOrNull(
          (p) => productIdFor(p) == purchase.productID,
        );
    final planId = (plan?.id ?? '').toString();

    final Map<String, dynamic> result;
    if (Platform.isIOS) {
      result = await controller.verifyApplePurchase(
        planId: planId,
        productId: purchase.productID,
        transactionId: purchase.purchaseID ?? '',
        receiptData: purchase.verificationData.serverVerificationData,
      );
    } else {
      result = await controller.verifyGooglePurchase(
        planId: planId,
        productId: purchase.productID,
        purchaseToken: purchase.verificationData.serverVerificationData,
      );
    }

    if (result['success'] == true) {
      if (purchase.pendingCompletePurchase) {
        await _iap.completePurchase(purchase);
      }
      // Android: consume the verified purchase so the same fixed-term plan
      // can be bought again after it expires (otherwise Play reports
      // "item already owned"). The plan status is tracked by the backend.
      if (Platform.isAndroid && purchase is GooglePlayPurchaseDetails) {
        try {
          await _iap
              .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
              .consumePurchase(purchase);
        } catch (_) {
          // Already consumed (e.g. by the backend); safe to ignore.
        }
      }
      final planName = (result['planName'] ?? plan?.planName ?? 'Premium').toString();
      await controller.changeUserType(planName);
      _pendingPlans.remove(purchase.productID);
      Get.toNamed(
        RouteName.congratulationScreen,
        arguments: {'planName': planName},
      );
    } else {
      // Leave purchase unfinished on verification failure so the store redelivers it.
      Utils.snackBar(
        'Verification Pending',
        (result['message'] ?? 'Could not verify purchase. Please try again.').toString(),
      );
    }
  }
}
