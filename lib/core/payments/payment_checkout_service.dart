import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';

/// Handles payments using the RevenueCat Purchases SDK.
class PaymentCheckoutService {
  PaymentCheckoutService(this._api);

  final ApiClient _api;

  /// Returns `null` on success, or an error message.
  Future<String?> purchaseGemPack(WidgetRef ref, String packId) async {
    try {
      // 1. Fetch available offerings
      final Offerings offerings = await Purchases.getOfferings();
      final Package? package = offerings.current?.getPackage(packId);

      if (package == null) {
        // Fallback: Purchase product directly by ID if offering mapping is missing
        await Purchases.purchaseProduct(packId);
      } else {
        // 2. Purchase package
        await Purchases.purchasePackage(package);
      }

      // 3. Reload user profile to sync updated gems count from backend webhooks
      await ref.read(profileNotifierProvider.notifier).load();
      return null;
    } on PlatformException catch (e) {
      // Handle cancellation error cleanly
      final PurchasesErrorCode errorCode = PurchasesErrorHelper.getErrorCode(e);
      if (errorCode == PurchasesErrorCode.purchaseCancelledError) {
        return 'Purchase cancelled';
      }
      return e.message ?? 'Purchase failed. Please try again.';
    } catch (e) {
      return e.toString();
    }
  }

  /// Returns `null` on success, or an error message.
  Future<String?> purchaseSubscription(WidgetRef ref, String planId) async {
    try {
      // 1. Fetch available offerings
      final Offerings offerings = await Purchases.getOfferings();
      final Package? package = offerings.current?.getPackage(planId);

      if (package == null) {
        // Fallback: Purchase product directly by ID
        await Purchases.purchaseProduct(planId);
      } else {
        // 2. Purchase package
        await Purchases.purchasePackage(package);
      }

      // 3. Reload user profile to sync premium status from backend webhooks
      await ref.read(profileNotifierProvider.notifier).load();
      return null;
    } on PlatformException catch (e) {
      final PurchasesErrorCode errorCode = PurchasesErrorHelper.getErrorCode(e);
      if (errorCode == PurchasesErrorCode.purchaseCancelledError) {
        return 'Purchase cancelled';
      }
      return e.message ?? 'Purchase failed. Please try again.';
    } catch (e) {
      return e.toString();
    }
  }
}

final paymentCheckoutServiceProvider = Provider<PaymentCheckoutService>((ref) {
  return PaymentCheckoutService(ref.watch(apiClientProvider));
});
