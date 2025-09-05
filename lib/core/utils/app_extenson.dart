import 'package:flutter/material.dart';

extension SnackBarExtension on BuildContext {
  ScaffoldFeatureController showSnackBar(String message) {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
    return ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(duration: const Duration(seconds: 1), content: Text(message)),
    );
  }
}

// extension LocalizationExtension on BuildContext {
//   AppLocalizations get tranlate => AppLocalizations.of(this)!;
// }

extension NavigationExtension on BuildContext {
  Future<T?> navigateNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }

  Future<T?> navigateRemoveNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(
      this,
    ).pushReplacementNamed<T, T>(routeName, arguments: arguments);
  }

  Future<T?> navigateNamedAndRemoveUntil<T>(
    String newRouteName,
    bool Function(Route<dynamic>) predicate, {
    Object? arguments,
  }) {
    return Navigator.of(
      this,
    ).pushNamedAndRemoveUntil<T>(newRouteName, predicate, arguments: arguments);
  }

  void navigateBack<T extends Object?>([T? result]) {
    return Navigator.of(this).pop(result);
  }
}

extension StringExtensions on String {
  String toCamelcase() {
    if (isEmpty) return this;
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}

extension DateTimeExtension on DateTime {
  bool isSameDate(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}
