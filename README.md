# smart_paywall_pro_kit

Drop-in **Pro Paywall, 24-Hour Rewarded Ad-Free Pass, and SHA-256 Promo Code** toolkit for Flutter with pluggable billing and Material 3 **EN + বাংলা** UI.

## Features

- **3 Monetization / Unlock Paths**: Store Billing (`CallbackBillingBackend`), 24h Rewarded Ad Pass (`grantTemporaryPass`), and offline SHA-256 hashed VIP/Promo codes (`PromoCodeHasher`).
- **1-Line `smart_ad_kit` Sync**: `onEntitlementChanged` keeps `adController.setAdFree(...)` in sync automatically.
- **Ready-Made EN + বাংলা UI**: `SmartPaywallSheet` and `ProStatusSettingsTile`.

## Install

```yaml
dependencies:
  smart_paywall_pro_kit:
    git:
      url: https://github.com/Keshab1997/smart_paywall_pro_kit.git
```

## License

MIT © Keshab Sarkar
