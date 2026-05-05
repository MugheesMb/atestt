extension StringExtension on String {
  bool get isValidEmail {
    final regex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(trim());
  }

  bool get isValidPassword {
    return trim().length >= 6;
  }

  bool get isNotBlank {
    return trim().isNotEmpty;
  }
}
