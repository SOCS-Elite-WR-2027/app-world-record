/// Privacy masking utilities to avoid exposing sensitive details in UI/logs.
abstract final class PrivacyUtils {
  static String maskEmail(String email) {
    final parts = email.trim().split('@');
    if (parts.length != 2) return '***';
    final name = parts.first;
    final visible = name.isNotEmpty ? name[0] : '*';
    return '$visible***@${parts.last}';
  }

  static String maskPhone(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length <= 4) return '••••';
    return '••••••${digits.substring(digits.length - 4)}';
  }

  static String maskFastagId(String id) {
    final clean = id.trim();
    if (clean.length <= 6) return '••••••';
    return '${clean.substring(0, 4)}••••${clean.substring(clean.length - 4)}';
  }
}
