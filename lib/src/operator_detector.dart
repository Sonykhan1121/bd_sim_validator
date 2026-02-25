/// Enum representing major Bangladeshi mobile operators.
enum BDOperator {
  grameenphone,
  robi,
  banglalink,
  teletalk,
  airtel,
  unknown
}

/// Utility class to detect the mobile operator of a Bangladeshi phone number.
class OperatorDetector {
  /// Mapping of [BDOperator] to their known phone number prefixes.
  static const Map<BDOperator, List<String>> _prefixes = {
    BDOperator.grameenphone: ['013', '017'],
    BDOperator.robi: ['018'],
    BDOperator.banglalink: ['014', '019'],
    BDOperator.teletalk: ['015'],
    BDOperator.airtel: ['016'],
  };

  /// Detects the operator of the given [number].
  ///
  /// The [number] can be in local (`0XXXXXXXXX`) or international
  /// (`+880XXXXXXXXX` or `880XXXXXXXXX`) formats.
  ///
  /// Returns the corresponding [BDOperator]. Returns [BDOperator.unknown]
  /// if the number is too short or the prefix does not match any operator.
  ///
  /// Example:
  /// ```dart
  /// OperatorDetector.detect('01712345678'); // BDOperator.grameenphone
  /// OperatorDetector.detect('+8801812345678'); // BDOperator.robi
  /// OperatorDetector.detect('019123'); // BDOperator.unknown
  /// ```
  static BDOperator detect(String number) {
    final cleaned = _clean(number);
    if (cleaned.length < 3) return BDOperator.unknown;
    final prefix = cleaned.substring(0, 3);

    for (final entry in _prefixes.entries) {
      if (entry.value.contains(prefix)) return entry.key;
    }

    return BDOperator.unknown;
  }

  /// Cleans the phone number by removing spaces, dashes, and parentheses.
  /// 
  /// Converts international formats (`+880` or `880`) to local format starting with `0`.
  static String _clean(String number) {
    number = number.replaceAll(RegExp(r'\s|-|\(|\)'), '');

    if (number.startsWith('+880')) number = '0${number.substring(4)}';
    if (number.startsWith('880')) number = '0${number.substring(3)}';

    return number;
  }
}