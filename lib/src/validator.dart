/// A utility class for validating Bangladeshi phone numbers.
///
/// Supports both **local** (starting with 0) and **international** (starting with +880 or 880) formats.
class BDPhoneValidator {
  /// Regular expression to match valid Bangladeshi phone numbers.
  ///
  /// - Must start with `0`, `880`, or `+880`.
  /// - Followed by `1` and a digit between `3` and `9`.
  /// - Then exactly 8 more digits.
  static final RegExp _regex = RegExp(
      r'^(?:\+?880|0)(1[3-9]\d{8})$'
  );

  /// Checks if the given [number] is a valid Bangladeshi phone number.
  ///
  /// Automatically removes spaces and dashes before validating.
  ///
  /// Returns `true` if valid, `false` otherwise.
  ///
  /// Example:
  /// ```dart
  /// BDPhoneValidator.isValid('01712345678'); // true
  /// BDPhoneValidator.isValid('+8801712345678'); // true
  /// BDPhoneValidator.isValid('012345'); // false
  /// ```
  static bool isValid(String number) {
    // Remove spaces and dashes
    final cleaned = number.replaceAll(RegExp(r'\s|-'), '');
    return _regex.hasMatch(cleaned);
  }
}