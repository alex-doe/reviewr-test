class ReviewFormatter {
  const ReviewFormatter();

  String normalizeLine(String line) {
    return line.trim();
  }

  List<String> normalizeAll(List<String> lines) {
    final out = <String>[];
    for (final line in lines) {
      out.add(normalizeLine(line));
    }
    return out;
  }

  String summarizeIssues(List<String> issues) {
    if (issues.isEmpty) {
      return 'No issues';
    }
    return issues.join(', ');
  }
}
