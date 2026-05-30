import 'dart:developer';

class AppLogger {
  static bool isEnabled = true;

  // ANSI colors (works in terminal / debug console)
  static const String _reset = "\x1B[0m";
  static const String _green = "\x1B[32m";
  static const String _red = "\x1B[31m";
  static const String _blue = "\x1B[34m";
  static const String _yellow = "\x1B[33m";

  static void info(String message, {String? tag, dynamic data}) {
    _print("INFO", message, tag, data, _green);
  }

  static void debug(String message, {String? tag, dynamic data}) {
    _print("DEBUG", message, tag, data, _blue);
  }

  static void warning(String message, {String? tag, dynamic data}) {
    _print("WARNING", message, tag, data, _yellow);
  }

  static void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
    dynamic data,
  }) {
    _print("ERROR", message, tag, data, _red);

    if (error != null) {
      _print("ERROR", "Exception: $error", tag, null, _red);
    }

    if (stackTrace != null) {
      _print("ERROR", "StackTrace: $stackTrace", tag, null, _red);
    }
  }

  static void _print(
    String level,
    String message,
    String? tag,
    dynamic data,
    String color,
  ) {
    if (!isEnabled) return;

    final time = DateTime.now().toIso8601String();
    final tagText = tag != null ? "[$tag]" : "";

    log("$color[$time] $level $tagText: $message$_reset");

    if (data != null) {
      log("$color DATA: $data$_reset");
    }
  }

  static void disable() => isEnabled = false;
  static void enable() => isEnabled = true;
}
