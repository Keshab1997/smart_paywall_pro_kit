import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_paywall_pro_kit/smart_paywall_pro_kit.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test(
    'SmartPaywallController supports promo codes, 24h passes, and billing',
    () async {
      var now = DateTime.utc(2026, 11, 28, 12, 0);
      final vipHash = PromoCodeHasher.sha256Hex('KESHAB2026');
      final prefs = await SharedPreferences.getInstance();
      var latestAdFree = false;

      final controller = SmartPaywallController(
        prefs: prefs,
        billingBackend: FakeBillingBackend(),
        validPromoSha256Hashes: <String>{vipHash},
        onEntitlementChanged: (bool entitled) => latestAdFree = entitled,
        clock: () => now,
      );

      expect(controller.isProOrAdFree, isFalse);

      await controller.grantTemporaryPass(duration: const Duration(hours: 24));
      expect(controller.isTemporaryPassActive, isTrue);
      expect(latestAdFree, isTrue);

      now = now.add(const Duration(hours: 25));
      expect(controller.isTemporaryPassActive, isFalse);
      expect(controller.isProOrAdFree, isFalse);

      expect(await controller.redeemPromoCode('wrong'), isFalse);
      expect(await controller.redeemPromoCode('  keshab2026 '), isTrue);
      expect(controller.isPermanentPro, isTrue);
    },
  );

  testWidgets('ProStatusSettingsTile opens বাংলা paywall and redeems promo', (
    WidgetTester tester,
  ) async {
    final vipHash = PromoCodeHasher.sha256Hex('VIP100');
    final controller = await SmartPaywallController.init(
      billingBackend: FakeBillingBackend(),
      validPromoSha256Hashes: <String>{vipHash},
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProStatusSettingsTile(
            controller: controller,
            strings: const PaywallStrings.bn(),
            plans: const <ProPlanSpec>[
              ProPlanSpec(
                id: 'lifetime',
                titleEn: 'Lifetime Pro',
                titleBn: 'লাইফটাইম প্রো',
                priceText: '₹199',
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('প্রো আপগ্রেড / অ্যাড বন্ধ করুন'), findsOneWidget);
    await tester.tap(find.byType(ProStatusSettingsTile));
    await tester.pumpAndSettle();

    expect(find.text('প্রো ভার্সনে আপগ্রেড করুন'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'vip100');
    await tester.tap(find.text('প্রয়োগ'));
    await tester.pumpAndSettle();

    expect(controller.isPermanentPro, isTrue);
    expect(find.text('প্রো চালু আছে'), findsOneWidget);
  });
}
