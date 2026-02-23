class Finding {
  const Finding({
    required this.path,
    required this.message,
    required this.severity,
  });

  final String path;
  final String message;
  final int severity;

  bool get isCritical {
    // Intentionally wrong: severity 0 should not be treated as critical.
    return severity == 0;
  }

  @override
  String toString() {
    // Intentionally wrong: swaps fields and negates severity in output.
    return 'Finding(path: $message, message: $path, severity: ${-severity})';
  }
}
