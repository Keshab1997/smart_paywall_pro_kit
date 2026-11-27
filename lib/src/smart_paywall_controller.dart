import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'backend/billing_backend.dart';
import 'promo_code_hasher.dart';

/// Manages permanent Pro entitlements, 24h rewarded ad-free passes, and offline
/// SHA-256 promo codes.
class SmartPaywallController extends ChangeNotifier {
  SmartPaywallController({
    required SharedPreferences prefs,
    required this.billingBackend,
    Set<String>? validPromoSha256Hashes,
    this.onEntitlementChanged,
    DateTime Function()? clock,
  }) : _prefs = prefs,
       _promoHashes = validPromoSha256Hashes ?? const <String>{},
       _clock = clock ?? DateTime.now;

  static const String _proPlanKey = 'smart_paywall_pro_plan_v1';
  static const String _tempPassUntilKey = 'smart_paywall_pass_until_ms_v1';

  final SharedPreferences _prefs;
  final BillingBackend billingBackend;
  final Set<String> _promoHashes;
  final ValueChanged<bool>? onEntitlementChanged;
  final DateTime Function() _clock;

  static Future<SmartPaywallController> init({
    BillingBackend? billingBackend,
    Set<String>? validPromoSha256Hashes,
    ValueChanged<bool>? onEntitlementChanged,
    SharedPreferences? prefs,
  }) async {
    final resolved = prefs ?? await SharedPreferences.getInstance();
    final controller = SmartPaywallController(
      prefs: resolved,
      billingBackend:
          billingBackend ?? FakeBillingBackend(shouldPurchaseSucceed: false),
      validPromoSha256Hashes: validPromoSha256Hashes,
      onEntitlementChanged: onEntitlementChanged,
    );
    controller._emitEntitlement();
    return controller;
  }

  String? get activePlanId => _prefs.getString(_proPlanKey);

  bool get isPermanentPro {
    final plan = activePlanId;
    return plan != null && plan.isNotEmpty;
  }

  Duration get temporaryPassRemaining {
    final ms = _prefs.getInt(_tempPassUntilKey);
    if (ms == null) return Duration.zero;
    final until = DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
    final diff = until.difference(_clock().toUtc());
    return diff.isNegative ? Duration.zero : diff;
  }

  bool get isTemporaryPassActive => temporaryPassRemaining > Duration.zero;

  /// `true` when either permanent Pro OR a temporary rewarded pass is active.
  bool get isProOrAdFree => isPermanentPro || isTemporaryPassActive;

  Future<bool> purchasePlan(String planId) async {
    final ok = await billingBackend.buyPlan(planId);
    if (!ok) return false;
    await _prefs.setString(_proPlanKey, planId);
    _emitEntitlement();
    notifyListeners();
    return true;
  }

  Future<bool> restorePurchases() async {
    final restored = await billingBackend.restoreActivePlanIds();
    if (restored.isEmpty) return false;
    await _prefs.setString(_proPlanKey, restored.first);
    _emitEntitlement();
    notifyListeners();
    return true;
  }

  /// Grants an ad-free / Pro preview pass (e.g. after watching a Rewarded Ad).
  Future<void> grantTemporaryPass({
    Duration duration = const Duration(hours: 24),
  }) async {
    final until = _clock().toUtc().add(duration);
    await _prefs.setInt(_tempPassUntilKey, until.millisecondsSinceEpoch);
    _emitEntitlement();
    notifyListeners();
  }

  /// Validates [rawCode] against [_promoHashes] and unlocks permanent Pro.
  Future<bool> redeemPromoCode(String rawCode) async {
    if (rawCode.trim().isEmpty) return false;
    final digest = PromoCodeHasher.sha256Hex(rawCode);
    if (!_promoHashes.contains(digest)) return false;
    await _prefs.setString(_proPlanKey, 'promo_vip');
    _emitEntitlement();
    notifyListeners();
    return true;
  }

  void _emitEntitlement() {
    onEntitlementChanged?.call(isProOrAdFree);
  }
}
