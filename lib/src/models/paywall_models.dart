/// A subscription or one-time unlock plan displayed on [SmartPaywallSheet].
class ProPlanSpec {
  const ProPlanSpec({
    required this.id,
    required this.titleEn,
    required this.titleBn,
    required this.priceText,
    this.badgeEn,
    this.badgeBn,
  });

  final String id;
  final String titleEn;
  final String titleBn;
  final String priceText;
  final String? badgeEn;
  final String? badgeBn;
}
