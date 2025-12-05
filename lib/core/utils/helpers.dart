import 'dart:math';
import 'package:flutter/material.dart';

class Helpers {
  // ⭐ Global Navigator Key (Novihagin helper)
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  /// ⭐ Returns global context safely
  static BuildContext? get globalContext => navigatorKey.currentContext;

  /// Random ID generator
  static String generateRandomId() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final rand = Random();
    return List.generate(
        8, (index) => chars[rand.nextInt(chars.length)]).join();
  }

  /// Clamp helper
  static double clamp(double value, double min, double max) {
    return value < min ? min : (value > max ? max : value);
  }

  /// ⭐ Global navigation helper
  static Future<dynamic>? push(Widget page) {
    return navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// ⭐ Global showDialog helper
  static Future<dynamic>? showGlobalDialog(Widget dialog) {
    if (globalContext == null) return null;
    return showDialog(
      context: globalContext!,
      builder: (_) => dialog,
    );
  }

  /// ⭐ Global SnackBar helper
  static void showSnack(String message) {
    if (globalContext == null) return;
    ScaffoldMessenger.of(globalContext!).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
