class StringUtils {
  StringUtils._();

  static bool isBlank(String? value) => value == null || value.trim().isEmpty;

  static String capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}
