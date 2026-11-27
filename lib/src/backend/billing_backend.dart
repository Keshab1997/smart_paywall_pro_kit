/// Pluggable store billing adapter (`in_app_purchase` / RevenueCat / custom).
abstract class BillingBackend {
  const BillingBackend();

  Future<bool> buyPlan(String planId);
  Future<Set<String>> restoreActivePlanIds();
}

/// Callback billing adapter so apps connect Play Billing without version locks.
class CallbackBillingBackend extends BillingBackend {
  const CallbackBillingBackend({
    required this.onBuyPlan,
    required this.onRestoreActivePlanIds,
  });

  final Future<bool> Function(String planId) onBuyPlan;
  final Future<Set<String>> Function() onRestoreActivePlanIds;

  @override
  Future<bool> buyPlan(String planId) => onBuyPlan(planId);

  @override
  Future<Set<String>> restoreActivePlanIds() => onRestoreActivePlanIds();
}

/// Deterministic billing backend for tests and offline previews.
class FakeBillingBackend extends BillingBackend {
  FakeBillingBackend({
    this.shouldPurchaseSucceed = true,
    Set<String>? restorablePlans,
  }) : restorablePlanIds = restorablePlans ?? <String>{};

  bool shouldPurchaseSucceed;
  final Set<String> restorablePlanIds;
  final List<String> purchasedHistory = <String>[];

  @override
  Future<bool> buyPlan(String planId) async {
    if (!shouldPurchaseSucceed) return false;
    purchasedHistory.add(planId);
    restorablePlanIds.add(planId);
    return true;
  }

  @override
  Future<Set<String>> restoreActivePlanIds() async =>
      Set<String>.from(restorablePlanIds);
}
