import 'dart:math';

/// A person's recovery code: the only key to their cloud account.
///
/// 20 characters from the Crockford base-32 alphabet (no I, L, O, U, so it
/// is easy to read aloud and copy by hand), shown as XXXXX-XXXXX-XXXXX-XXXXX.
///   * chars 0-7  : account id (public part, used to find the account)
///   * chars 8-18 : secret (55 random bits)
///   * char 19    : check character, catches typos before going online
/// Together the 19 random characters carry 95 bits, so the code cannot be
/// guessed; the server also rate-limits wrong attempts.
class RecoveryCode {
  static const alphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';
  static const length = 20;
  static const idLength = 8;

  /// Normalized form: 20 upper-case alphabet characters, no dashes.
  final String value;
  const RecoveryCode._(this.value);

  factory RecoveryCode.generate([Random? random]) {
    final r = random ?? Random.secure();
    final body = List.generate(length - 1, (_) => alphabet[r.nextInt(32)]).join();
    return RecoveryCode._(body + _check(body));
  }

  /// Parses what a person typed. Accepts lower case, spaces and dashes, and
  /// the usual look-alikes (O→0, I/L→1). Returns null if it is not a valid
  /// code, including when the check character does not match (a typo).
  static RecoveryCode? tryParse(String input) {
    final buf = StringBuffer();
    for (final ch in input.toUpperCase().split('')) {
      if (ch == ' ' || ch == '-' || ch == '\u2010' || ch == '\u2013' || ch == '\u2014') continue;
      final c = switch (ch) {
        'O' => '0',
        'I' || 'L' => '1',
        _ => ch,
      };
      if (!alphabet.contains(c)) return null;
      buf.write(c);
    }
    final s = buf.toString();
    if (s.length != length) return null;
    final body = s.substring(0, length - 1);
    if (_check(body) != s[length - 1]) return null;
    return RecoveryCode._(s);
  }

  /// How many characters of a code the input has so far (for "12 / 20").
  static int typedLength(String input) => input.replaceAll(RegExp(r'[\s\-\u2010\u2013\u2014]'), '').length;

  /// Weighted check character (mod 31, a prime): catches a single wrong
  /// character or a swap of two neighbours, except the one pair 0/Z.
  static String _check(String body) {
    var sum = 0;
    for (var i = 0; i < body.length; i++) {
      sum += (i + 1) * alphabet.indexOf(body[i]);
    }
    return alphabet[sum % 31];
  }

  String get accountId => value.substring(0, idLength);

  /// The sign-in identity in Firebase Auth. No email is ever sent to it; it
  /// only names the account.
  String get loginEmail => '${accountId.toLowerCase()}@users.dudhcard.app';

  String get password => value;

  /// XXXXX-XXXXX-XXXXX-XXXXX for display.
  String get display => [for (var i = 0; i < length; i += 5) value.substring(i, i + 5)].join('-');

  @override
  bool operator ==(Object other) => other is RecoveryCode && other.value == value;
  @override
  int get hashCode => value.hashCode;
  @override
  String toString() => 'RecoveryCode($accountId…)'; // never log the secret
}
