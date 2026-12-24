import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';

/// Handles payments using the RevenueCat Purchases SDK.
class PaymentCheckoutService {
  /// Returns `null` on success, or an error message.
  Future<String?> purchaseGemPack(WidgetRef ref, String packId) {
    final packs = ref.read(adRuntimeConfigProvider).payments.gemPacks;
    final matching = packs.where((p) => p.id == packId);
    final String? playProductId = matching.isNotEmpty ? matching.first.playProductId : null;
    return _purchase(
      ref,
      offeringKey: packId,
      playProductId: playProductId,
      category: ProductCategory.nonSubscription,
    );
  }

  /// Returns `null` on success, or an error message.
  Future<String?> purchaseSubscription(WidgetRef ref, String planId) {
    final plans = ref.read(adRuntimeConfigProvider).payments.subscriptionPlans;
    final matching = plans.where((p) => p.id == planId);
    final String? playProductId = matching.isNotEmpty ? matching.first.playProductId : null;
    return _purchase(
      ref,
      offeringKey: planId,
      playProductId: playProductId,
      category: ProductCategory.subscription,
    );
  }

  Future<String?> _purchase(
    WidgetRef ref, {
    required String offeringKey,
    required String? playProductId,
    required ProductCategory category,
  }) async {
    try {
      final Offerings offerings = await Purchases.getOfferings();
      final Package? package = offerings.current?.getPackage(offeringKey);

      if (package != null) {
        await Purchases.purchase(PurchaseParams.package(package));
      } else {
        final String purchaseId = (playProductId != null && playProductId.trim().isNotEmpty)
            ? playProductId.trim()
            : offeringKey;
        final List<StoreProduct> products = await Purchases.getProducts(
          <String>[purchaseId],
          productCategory: category,
        );
        if (products.isEmpty) {
          return 'Product unavailable in store. Please try again later.';
        }
        await Purchases.purchase(PurchaseParams.storeProduct(products.first));
      }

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
  return PaymentCheckoutService();
});
