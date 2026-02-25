/// A utility class for formatting Bangladeshi phone numbers.
///
/// Provides methods to convert a phone number to **international**
/// (`+880`) or **local** (`0`) formats.
class BDPhoneFormatter {
  /// Converts a phone number to **international format**.
  ///
  /// Removes any leading `0` or `880` or `+880` and prepends `+880`.
  ///
  /// Example:
  /// ```dart
  /// BDPhoneFormatter.toInternational('01712345678'); // '+8801712345678'
  /// BDPhoneFormatter.toInternational('+8801712345678'); // '+8801712345678'
  /// ```
  static String toInternational(String number) {
    final digits = _extractCore(number);
    return '+880$digits';
  }

  /// Converts a phone number to **local format**.
  ///
  /// Removes any leading `0` or `880` or `+880` and prepends `0`.
  ///
  /// Example:
  /// ```dart
  /// BDPhoneFormatter.toLocal('01712345678'); // '01712345678'
  /// BDPhoneFormatter.toLocal('+8801712345678'); // '01712345678'
  /// ```
  static String toLocal(String number) {
    final digits = _extractCore(number);
    return '0$digits';
  }

  /// Extracts the "core" digits of a Bangladeshi phone number.
  ///
  /// Removes all spaces and dashes, then removes leading `+880`, `880`, or `0`.
  /// Returns only the main 9-digit local number.
  ///
  /// Example:
  /// ```dart
  /// _extractCore('017-123-45678'); // '1712345678'
  /// _extractCore('+8801712345678'); // '1712345678'
  /// ```
  static String _extractCore(String number) {
    // Remove spaces or dashes
    number = number.replaceAll(RegExp(r'\s|-'), '');

    // Remove leading country/local codes
    if (number.startsWith('+880')) return number.substring(4);
    if (number.startsWith('880')) return number.substring(3);
    if (number.startsWith('0')) return number.substring(1);

    return number;
  }
}