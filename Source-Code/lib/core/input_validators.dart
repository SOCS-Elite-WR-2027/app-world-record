/// Centralized input validation and sanitization helpers for TollMate.
abstract final class InputValidators {
  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _vehicleRegRegex = RegExp(r'^[A-Z]{2}\s?\d{1,2}\s?[A-Z]{1,3}\s?\d{1,4}$');
  static final _phoneRegex = RegExp(r'^\+?[\d\s\-]{8,15}$');

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required';
    if (!_emailRegex.hasMatch(v)) return 'Enter a valid email address';
    return null;
  }

  static String? password(String? value, {int minLength = 8}) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password is required';
    if (v.length < minLength) return 'Minimum $minLength characters required';
    return null;
  }

  static String? phone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Phone number is required';
    if (!_phoneRegex.hasMatch(v)) return 'Enter a valid phone number';
    return null;
  }

  static String? vehicleRegistration(String? value) {
    final v = (value ?? '').trim().toUpperCase();
    if (v.isEmpty) return 'Registration number is required';
    if (!_vehicleRegRegex.hasMatch(v)) return 'Use format like MH 12 AB 1234';
    return null;
  }

  static String? fastagId(String? value) {
    final v = (value ?? '').trim().toUpperCase();
    if (v.length < 8) return 'Enter a valid FASTag ID (min 8 characters)';
    return null;
  }

  static String? positiveAmount(String? value) {
    final parsed = double.tryParse((value ?? '').trim());
    if (parsed == null || parsed <= 0) return 'Enter an amount greater than 0';
    return null;
  }

  /// Neutralizes CSV formula-injection prefixes (=, +, -, @) when exporting.
  static String sanitizeCsvCell(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';
    final first = trimmed[0];
    if (first == '=' || first == '+' || first == '-' || first == '@') {
      return "'$trimmed";
    }
    return trimmed;
  }
}
