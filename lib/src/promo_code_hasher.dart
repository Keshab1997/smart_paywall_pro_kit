import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Hashes promo/VIP codes (trimmed, uppercased) with SHA-256 so raw promo codes
/// never need to be hardcoded in app binaries.
class PromoCodeHasher {
  const PromoCodeHasher._();

  static String normalize(String raw) => raw.trim().toUpperCase();

  static String sha256Hex(String rawCode) {
    final normalized = normalize(rawCode);
    return sha256
        .convert(utf8.encode('smart_paywall_v1:$normalized'))
        .toString();
  }
}
