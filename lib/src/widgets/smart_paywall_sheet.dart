import 'package:flutter/material.dart';

import '../models/paywall_models.dart';
import '../models/paywall_strings.dart';
import '../smart_paywall_controller.dart';

/// Material 3 EN + বাংলা Pro upgrade sheet with plan cards, optional 24h
/// rewarded ad-free button, promo code redemption, and restore purchases.
class SmartPaywallSheet extends StatefulWidget {
  const SmartPaywallSheet({
    super.key,
    required this.controller,
    required this.plans,
    this.benefitsEn = const <String>[
      '100% Ad-free experience',
      'Unlimited exports & backups',
      'Support indie development',
    ],
    this.benefitsBn = const <String>[
      'সম্পূর্ণ বিজ্ঞাপনমুক্ত অভিজ্ঞতা',
      'আনলিমিটেড এক্সপোর্ট ও ব্যাকআপ',
      'নতুন ফিচার সবার আগে পান',
    ],
    this.onWatchRewardedAd,
    this.strings = const PaywallStrings.en(),
  });

  final SmartPaywallController controller;
  final List<ProPlanSpec> plans;
  final List<String> benefitsEn;
  final List<String> benefitsBn;
  final Future<bool> Function()? onWatchRewardedAd;
  final PaywallStrings strings;

  static Future<void> show(
    BuildContext context, {
    required SmartPaywallController controller,
    required List<ProPlanSpec> plans,
    List<String>? benefitsEn,
    List<String>? benefitsBn,
    Future<bool> Function()? onWatchRewardedAd,
    PaywallStrings strings = const PaywallStrings.en(),
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (BuildContext _) => SmartPaywallSheet(
        controller: controller,
        plans: plans,
        benefitsEn:
            benefitsEn ??
            const <String>[
              '100% Ad-free experience',
              'Unlimited exports & backups',
              'Support indie development',
            ],
        benefitsBn:
            benefitsBn ??
            const <String>[
              'সম্পূর্ণ বিজ্ঞাপনমুক্ত অভিজ্ঞতা',
              'আনলিমিটেড এক্সপোর্ট ও ব্যাকআপ',
              'নতুন ফিচার সবার আগে পান',
            ],
        onWatchRewardedAd: onWatchRewardedAd,
        strings: strings,
      ),
    );
  }

  @override
  State<SmartPaywallSheet> createState() => _SmartPaywallSheetState();
}

class _SmartPaywallSheetState extends State<SmartPaywallSheet> {
  late String _selectedPlanId;
  final TextEditingController _promoCtrl = TextEditingController();
  String? _statusError;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _selectedPlanId = widget.plans.isNotEmpty ? widget.plans.first.id : 'pro';
  }

  @override
  void dispose() {
    _promoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final bn = widget.strings.bangla;
    final benefits = bn ? widget.benefitsBn : widget.benefitsEn;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        4,
        20,
        24 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                Icons.workspace_premium_rounded,
                size: 30,
                color: colors.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.strings.sheetTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            widget.strings.sheetSubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          ...benefits.map(
            (String b) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: <Widget>[
                  Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: colors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(b)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...widget.plans.map((ProPlanSpec plan) {
            final selected = plan.id == _selectedPlanId;
            final badge = bn ? plan.badgeBn : plan.badgeEn;
            return Card(
              elevation: 0,
              color: selected
                  ? colors.primaryContainer.withValues(alpha: 0.55)
                  : colors.surfaceContainerLow,
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                onTap: () => setState(() => _selectedPlanId = plan.id),
                leading: Icon(
                  selected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  color: selected ? colors.primary : null,
                ),
                title: Text(
                  bn ? plan.titleBn : plan.titleEn,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: badge != null ? Text(badge) : null,
                trailing: Text(
                  plan.priceText,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            );
          }),
          if (widget.plans.isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _busy
                  ? null
                  : () async {
                      setState(() {
                        _busy = true;
                        _statusError = null;
                      });
                      final ok = await widget.controller.purchasePlan(
                        _selectedPlanId,
                      );
                      if (!context.mounted) return;
                      setState(() => _busy = false);
                      if (ok) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(widget.strings.unlockedSnackBar),
                          ),
                        );
                        Navigator.of(context).pop();
                      }
                    },
              child: Text(widget.strings.continueCta),
            ),
          ],
          if (widget.onWatchRewardedAd != null) ...<Widget>[
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _busy
                  ? null
                  : () async {
                      setState(() => _busy = true);
                      final rewarded = await widget.onWatchRewardedAd!();
                      if (rewarded) {
                        await widget.controller.grantTemporaryPass();
                      }
                      if (!context.mounted) return;
                      setState(() => _busy = false);
                      if (rewarded) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(widget.strings.unlockedSnackBar),
                          ),
                        );
                        Navigator.of(context).pop();
                      }
                    },
              icon: const Icon(Icons.play_circle_outline_rounded, size: 18),
              label: Text(widget.strings.watchAdFor24hLabel),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  controller: _promoCtrl,
                  decoration: InputDecoration(
                    hintText: widget.strings.promoCodeHint,
                    isDense: true,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.tonal(
                onPressed: () async {
                  final ok = await widget.controller.redeemPromoCode(
                    _promoCtrl.text,
                  );
                  if (!context.mounted) return;
                  if (ok) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(widget.strings.unlockedSnackBar)),
                    );
                    Navigator.of(context).pop();
                  } else {
                    setState(
                      () => _statusError = widget.strings.invalidPromoMessage,
                    );
                  }
                },
                child: Text(widget.strings.applyPromoLabel),
              ),
            ],
          ),
          if (_statusError != null) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              _statusError!,
              style: TextStyle(color: colors.error, fontSize: 12.5),
            ),
          ],
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: () async {
                final ok = await widget.controller.restorePurchases();
                if (!context.mounted) return;
                if (ok) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(widget.strings.unlockedSnackBar)),
                  );
                  Navigator.of(context).pop();
                } else {
                  setState(
                    () => _statusError = widget.strings.restoredNothingMessage,
                  );
                }
              },
              child: Text(widget.strings.restoreLabel),
            ),
          ),
        ],
      ),
    );
  }
}
