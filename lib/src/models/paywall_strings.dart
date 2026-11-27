/// Built-in English & বাংলা UI strings for `smart_paywall_pro_kit`.
class PaywallStrings {
  const PaywallStrings({
    required this.bangla,
    required this.sheetTitle,
    required this.sheetSubtitle,
    required this.continueCta,
    required this.watchAdFor24hLabel,
    required this.promoCodeHint,
    required this.applyPromoLabel,
    required this.invalidPromoMessage,
    required this.unlockedSnackBar,
    required this.restoreLabel,
    required this.restoredNothingMessage,
    required this.settingsTileProTitle,
    required this.settingsTileFreeTitle,
    required this.settingsTileProSubtitle,
    required this.settingsTileTempPassPrefix,
    required this.settingsTileFreeSubtitle,
  });

  const PaywallStrings.en()
    : bangla = false,
      sheetTitle = 'Upgrade to Pro',
      sheetSubtitle = 'Remove all ads and unlock every premium tool.',
      continueCta = 'Unlock Selected Plan',
      watchAdFor24hLabel = 'Watch 1 Short Ad → 24h Ad-Free',
      promoCodeHint = 'Enter promo / VIP code',
      applyPromoLabel = 'Apply',
      invalidPromoMessage = 'Invalid or expired promo code.',
      unlockedSnackBar = 'Pro benefits activated!',
      restoreLabel = 'Restore Purchases',
      restoredNothingMessage = 'No previous purchases found.',
      settingsTileProTitle = 'Pro Active',
      settingsTileFreeTitle = 'Upgrade to Pro / Remove Ads',
      settingsTileProSubtitle = 'All premium features & ad-free mode unlocked',
      settingsTileTempPassPrefix = 'Ad-free pass active: ',
      settingsTileFreeSubtitle = 'Unlock ad-free experience or redeem a code';

  const PaywallStrings.bn()
    : bangla = true,
      sheetTitle = 'প্রো ভার্সনে আপগ্রেড করুন',
      sheetSubtitle = 'সব বিজ্ঞাপন বন্ধ করুন ও প্রিমিয়াম সুবিধা চালু করুন।',
      continueCta = 'প্ল্যানটি আনলক করুন',
      watchAdFor24hLabel = '১টি ছোট অ্যাড দেখুন → ২৪ ঘণ্টা অ্যাড-ফ্রি',
      promoCodeHint = 'প্রোমো বা VIP কোড লিখুন',
      applyPromoLabel = 'প্রয়োগ',
      invalidPromoMessage = 'প্রোমো কোডটি সঠিক নয়।',
      unlockedSnackBar = 'প্রো সুবিধা চালু হয়েছে!',
      restoreLabel = 'আগের কেনাকাটা ফিরিয়ে আনুন',
      restoredNothingMessage = 'আগের কোনো প্রো প্ল্যান পাওয়া যায়নি।',
      settingsTileProTitle = 'প্রো চালু আছে',
      settingsTileFreeTitle = 'প্রো আপগ্রেড / অ্যাড বন্ধ করুন',
      settingsTileProSubtitle = 'সব প্রিমিয়াম সুবিধা ও অ্যাড-ফ্রি মোড চালু',
      settingsTileTempPassPrefix = 'অ্যাড-ফ্রি পাস বাকি: ',
      settingsTileFreeSubtitle =
          'বিজ্ঞাপনমুক্ত অ্যাপ অথবা প্রোমো কোড ব্যবহার করুন';

  final bool bangla;
  final String sheetTitle;
  final String sheetSubtitle;
  final String continueCta;
  final String watchAdFor24hLabel;
  final String promoCodeHint;
  final String applyPromoLabel;
  final String invalidPromoMessage;
  final String unlockedSnackBar;
  final String restoreLabel;
  final String restoredNothingMessage;
  final String settingsTileProTitle;
  final String settingsTileFreeTitle;
  final String settingsTileProSubtitle;
  final String settingsTileTempPassPrefix;
  final String settingsTileFreeSubtitle;
}
