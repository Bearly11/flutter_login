class Validators {
  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email is required';
    final pattern = RegExp(r'^[\w\.-]+@([\w-]+\.)+[A-Za-z]{2,}$');
    if (!pattern.hasMatch(v.trim())) return 'Enter a valid email';
    return null;
  }

  static String? minLength(String? v, int min, {String label = 'Value'}) {
    if (v == null || v.length < min) return '$label must be at least $min characters';
    return null;
  }

  static String? phone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Phone is required';
    final onlyDigits = v.replaceAll(RegExp(r'\D'), '');
    if (onlyDigits.length < 8) return 'Phone must be at least 8 digits';
    if (!RegExp(r'^\d+$').hasMatch(onlyDigits)) return 'Phone must be numeric';
    return null;
  }
}
