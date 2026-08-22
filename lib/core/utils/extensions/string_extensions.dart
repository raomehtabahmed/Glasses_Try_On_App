import 'package:intl/intl.dart';

extension StringExtensions on String {
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String get toTitleCase {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  bool get isValidPhone {
    final cleaned = replaceAll(RegExp(r'[\s\-]'), '');
    return RegExp(r'^(03\d{9}|\+923\d{9})$').hasMatch(cleaned);
  }

  bool get isValidEmail {
    if (trim().isEmpty) return false;
    return RegExp(
      r'^[a-zA-Z0-9.!#$%&*+/=?^_`{|}~-]+@[a-zA-Z0-9]'
      r'(?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?'
      r'(?:\.[a-zA-Z]{2,})+$',
    ).hasMatch(trim());
  }

  String get toCurrency {
    final number = double.tryParse(this);
    if (number == null) return this;
    final formatter = NumberFormat.currency(
      symbol: 'Rs. ',
      decimalDigits: number == number.roundToDouble() ? 0 : 2,
    );
    return formatter.format(number);
  }

  String toCurrencyFromDouble(double amount) {
    final formatter = NumberFormat.currency(
      symbol: 'Rs. ',
      decimalDigits: amount == amount.roundToDouble() ? 0 : 2,
    );
    return formatter.format(amount);
  }

  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }

  bool get isNumeric {
    if (isEmpty) return false;
    return double.tryParse(this) != null;
  }

  String get removeWhitespace => replaceAll(RegExp(r'\s+'), '');

  bool get isUrl {
    final regex = RegExp(
      r'^https?:\/\/[^\s]+$',
    );
    return regex.hasMatch(this);
  }
}

extension DoubleCurrency on double {
  String get toCurrency {
    final formatter = NumberFormat.currency(
      symbol: 'Rs. ',
      decimalDigits: this == roundToDouble() ? 0 : 2,
    );
    return formatter.format(this);
  }
}
