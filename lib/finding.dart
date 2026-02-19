enum Severity {
  info,
  warning,
  error,
}

class Finding {
  const Finding({
    required this.path,
    required this.message,
    required this.severity,
    required this.line,
    this.side = 'RIGHT',
    this.rule,
  });

  final String path;
  final String message;
  final Severity severity;
  final int line;
  final String side;
  final String? rule;
}
