import 'dart:async';

import 'package:flutter/material.dart';

import '../models/paywall_models.dart';
import '../models/paywall_strings.dart';
import '../smart_paywall_controller.dart';
import 'smart_paywall_sheet.dart';

/// Drop-in Settings tile displaying Pro status or opening [SmartPaywallSheet].
class ProStatusSettingsTile extends StatelessWidget {
  const ProStatusSettingsTile({
    super.key,
    required this.controller,
    required this.plans,
    this.onWatchRewardedAd,
    this.strings = const PaywallStrings.en(),
  });

  final SmartPaywallController controller;
  final List<ProPlanSpec> plans;
  final Future<bool> Function()? onWatchRewardedAd;
  final PaywallStrings strings;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, Widget? _) {
        final permanent = controller.isPermanentPro;
        final temp = controller.isTemporaryPassActive;
        final hrs = controller.temporaryPassRemaining.inHours;

        final String subtitle;
        if (permanent) {
          subtitle = strings.settingsTileProSubtitle;
        } else if (temp) {
          subtitle = '${strings.settingsTileTempPassPrefix}${hrs}h';
        } else {
          subtitle = strings.settingsTileFreeSubtitle;
        }

        return ListTile(
          leading: Icon(
            Icons.workspace_premium_rounded,
            color: (permanent || temp) ? colors.primary : null,
          ),
          title: Text(
            (permanent || temp)
                ? strings.settingsTileProTitle
                : strings.settingsTileFreeTitle,
          ),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () {
            unawaited(
              SmartPaywallSheet.show(
                context,
                controller: controller,
                plans: plans,
                onWatchRewardedAd: onWatchRewardedAd,
                strings: strings,
              ),
            );
          },
        );
      },
    );
  }
}
