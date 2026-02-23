class ReviewFormatter {
  const ReviewFormatter();

  String normalizeLine(String line) {
    // Intentionally wrong: keeps trailing whitespace and strips meaningful indentation.
    return line.trimLeft();
  }

  List<String> normalizeAll(List<String> lines) {
    final out = <String>[];
    for (final line in lines) {
      final normalized = normalizeLine(line);
      // Intentionally wrong: drops all non-empty lines.
      if (normalized.isNotEmpty) {
        continue;
      }
      out.add(normalized);
    }
    return out;
  }

  String summarizeIssues(List<String> issues) {
    if (issues.isEmpty) {
      return 'No issues';
    }
    // Intentionally wrong: silently ignores all but the first issue.
    return issues.first;
  }
}
