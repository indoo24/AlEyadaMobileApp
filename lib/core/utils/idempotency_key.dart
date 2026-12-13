import 'dart:math';

final _random = Random.secure();

/// A random (version 4) UUID, for an endpoint's `idempotency_key`.
///
/// Make one per user intent — one tap of "save" — and send the same one with
/// every retry of that intent, so a request that went through but whose answer
/// was lost is not applied twice.
String newIdempotencyKey() {
  final b = List<int>.generate(16, (_) => _random.nextInt(256));
  b[6] = (b[6] & 0x0f) | 0x40; // version 4
  b[8] = (b[8] & 0x3f) | 0x80; // RFC 4122 variant
  final hex = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-'
      '${hex.substring(16, 20)}-${hex.substring(20)}';
}
