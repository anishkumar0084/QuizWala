class GemPackConfig {
  const GemPackConfig({
    required this.id,
    required this.gems,
    required this.priceInr,
    this.label,
    this.playProductId,
  });

  factory GemPackConfig.fromJson(Map<String, dynamic> json) {
    return GemPackConfig(
      id: json['id'] as String? ?? '',
      gems: (json['gems'] as num?)?.toInt() ?? 0,
      priceInr: (json['priceInr'] as num?)?.toInt() ?? 0,
      label: json['label'] as String?,
      playProductId: (json['playProductId'] as String?)?.trim(),
    );
  }

  final String id;
  final int gems;
  final int priceInr;
  final String? label;
  final String? playProductId;
}

class SubscriptionPlanConfig {
  const SubscriptionPlanConfig({
    required this.id,
    required this.name,
    required this.priceInr,
    required this.durationDays,
    required this.planType,
    this.playProductId,
  });

  factory SubscriptionPlanConfig.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlanConfig(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      priceInr: (json['priceInr'] as num?)?.toInt() ?? 0,
      durationDays: (json['durationDays'] as num?)?.toInt() ?? 30,
      planType: json['planType'] as String? ?? 'premium',
      playProductId: (json['playProductId'] as String?)?.trim(),
    );
  }

  final String id;
  final String name;
  final int priceInr;
  final int durationDays;
  final String planType;
  final String? playProductId;
}

class MobilePaymentsConfig {
  const MobilePaymentsConfig({
    this.razorpayEnabled = false,
    this.razorpayKeyId = '',
    this.checkoutBaseUrl = '',
    this.googlePlayIapEnabled = false,
    this.appleIapEnabled = false,
    this.paymentsTestMode = false,
    this.gemPacks = const <GemPackConfig>[],
    this.subscriptionPlans = const <SubscriptionPlanConfig>[],
    this.revenuecatEnabled = false,
    this.revenuecatApiKeyAndroid = '',
    this.revenuecatApiKeyIos = '',
    this.revenuecatEntitlementId = 'premium',
  });

  factory MobilePaymentsConfig.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const MobilePaymentsConfig();
    final List<GemPackConfig> packs = <GemPackConfig>[];
    final Object? rawPacks = json['gemPacks'];
    if (rawPacks is List) {
      for (final Object? item in rawPacks) {
        if (item is Map<String, dynamic>) {
          packs.add(GemPackConfig.fromJson(item));
        }
      }
    }
    final List<SubscriptionPlanConfig> plans = <SubscriptionPlanConfig>[];
    final Object? rawPlans = json['subscriptionPlans'];
    if (rawPlans is List) {
      for (final Object? item in rawPlans) {
        if (item is Map<String, dynamic>) {
          plans.add(SubscriptionPlanConfig.fromJson(item));
        }
      }
    }
    return MobilePaymentsConfig(
      razorpayEnabled: json['razorpayEnabled'] as bool? ?? false,
      razorpayKeyId: json['razorpayKeyId'] as String? ?? '',
      checkoutBaseUrl: json['checkoutBaseUrl'] as String? ?? '',
      googlePlayIapEnabled: json['googlePlayIapEnabled'] as bool? ?? false,
      appleIapEnabled: json['appleIapEnabled'] as bool? ?? false,
      paymentsTestMode: json['paymentsTestMode'] as bool? ?? false,
      gemPacks: packs,
      subscriptionPlans: plans,
      revenuecatEnabled: json['revenuecatEnabled'] as bool? ?? false,
      revenuecatApiKeyAndroid: json['revenuecatApiKeyAndroid'] as String? ?? '',
      revenuecatApiKeyIos: json['revenuecatApiKeyIos'] as String? ?? '',
      revenuecatEntitlementId: json['revenuecatEntitlementId'] as String? ?? 'premium',
    );
  }

  final bool razorpayEnabled;
  final String razorpayKeyId;
  final String checkoutBaseUrl;
  final bool googlePlayIapEnabled;
  final bool appleIapEnabled;
  final bool paymentsTestMode;
  final List<GemPackConfig> gemPacks;
  final List<SubscriptionPlanConfig> subscriptionPlans;
  final bool revenuecatEnabled;
  final String revenuecatApiKeyAndroid;
  final String revenuecatApiKeyIos;
  final String revenuecatEntitlementId;

  bool get hasAnyPaymentMethod =>
      paymentsTestMode || razorpayEnabled || googlePlayIapEnabled || appleIapEnabled || revenuecatEnabled;
}

class PaymentOrderResult {
  const PaymentOrderResult({
    required this.orderId,
    this.razorpayOrderId,
    required this.testMode,
    this.checkoutUrl,
  });

  factory PaymentOrderResult.fromJson(Map<String, dynamic> json) {
    return PaymentOrderResult(
      orderId: json['orderId'] as String? ?? '',
      razorpayOrderId: json['razorpayOrderId'] as String?,
      testMode: json['testMode'] as bool? ?? false,
      checkoutUrl: json['checkoutUrl'] as String?,
    );
  }

  final String orderId;
  final String? razorpayOrderId;
  final bool testMode;
  final String? checkoutUrl;
}
