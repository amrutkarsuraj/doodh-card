import 'package:intl/intl.dart';

/// Money is stored as integer paise, volume as integer millilitres,
/// rates as integer paise per litre (PRD §6).
const int maxDeliveryMl = 100000;
const int maxRatePaisePerLitre = 1000000; // ₹10,000/L
const int maxPaymentPaise = 100000000; // ₹10,00,000

/// Round each delivery line to the nearest paise, half-up, integer math.
int lineAmountPaise(int volumeMl, int ratePaisePerLitre) => (volumeMl * ratePaisePerLitre + 500) ~/ 1000;

const _devanagari = '०१२३४५६७८९';

/// Converts Devanagari digits and stray spaces/commas into plain ASCII.
String normalizeNumberInput(String input) {
  final b = StringBuffer();
  for (final ch in input.trim().split('')) {
    final i = _devanagari.indexOf(ch);
    if (i >= 0) {
      b.write(i);
    } else if (ch == ',' || ch == ' ' || ch == '₹') {
      continue;
    } else {
      b.write(ch);
    }
  }
  return b.toString();
}

/// Parses a decimal string into an integer with [scaleDigits] decimals.
/// Returns null when malformed or has too many decimals.
int? _parseScaled(String raw, int scaleDigits) {
  final s = normalizeNumberInput(raw);
  if (!RegExp(r'^\d{1,9}(\.\d*)?$').hasMatch(s) && !RegExp(r'^\.\d+$').hasMatch(s)) {
    return null;
  }
  final parts = s.split('.');
  final whole = parts[0].isEmpty ? 0 : int.parse(parts[0]);
  var frac = parts.length > 1 ? parts[1] : '';
  if (frac.length > scaleDigits) return null;
  frac = frac.padRight(scaleDigits, '0');
  var scale = 1;
  for (var i = 0; i < scaleDigits; i++) {
    scale *= 10;
  }
  return whole * scale + (frac.isEmpty ? 0 : int.parse(frac));
}

/// "1.25" litres -> 1250 ml. Max 3 decimals.
int? parseLitresToMl(String raw) {
  final v = _parseScaled(raw, 3);
  if (v == null || v > maxDeliveryMl) return null;
  return v;
}

/// "62.50" rupees -> 6250 paise. Max 2 decimals.
int? parseRupeesToPaise(String raw, {int max = maxPaymentPaise}) {
  final v = _parseScaled(raw, 2);
  if (v == null || v > max) return null;
  return v;
}

final _inr0 = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
final _inr2 = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);

String formatRupees(int paise) {
  final neg = paise < 0;
  final abs = paise.abs();
  final s = abs % 100 == 0 ? _inr0.format(abs ~/ 100) : _inr2.format(abs / 100);
  return neg ? '−$s' : s;
}

/// Plain decimal string for editing fields ("62.5", "60").
String rupeesInput(int paise) {
  if (paise % 100 == 0) return '${paise ~/ 100}';
  return (paise / 100).toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');
}

String litresInput(int ml) {
  if (ml % 1000 == 0) return '${ml ~/ 1000}';
  return (ml / 1000).toStringAsFixed(3).replaceFirst(RegExp(r'0+$'), '');
}

String formatLitres(int ml) => '${litresInput(ml)} L';
