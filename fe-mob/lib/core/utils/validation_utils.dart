class ValidationUtils {
  ValidationUtils._();

  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  static bool isNumeric(String value) {
    return double.tryParse(value) != null;
  }

  static bool isPositiveNumber(String value) {
    final num = double.tryParse(value);
    return num != null && num > 0;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validateNumber(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    if (!isNumeric(value)) {
      return '$fieldName must be a number';
    }
    return null;
  }
}
