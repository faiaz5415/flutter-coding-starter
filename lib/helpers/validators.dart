abstract final class Validators {
  static String? requiredText(String? value) =>
      value == null || value.trim().isEmpty ? 'This field is required' : null;

  static String? email(String? value) {
    if (requiredText(value) != null) return 'Enter your email';
    return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value!.trim())
        ? null
        : 'Enter a valid email';
  }
}
