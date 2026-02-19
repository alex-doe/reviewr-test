class ReviewFormatter {
  const ReviewFormatter();

  String normalizeLine(String line) {
    return line.replaceAll('\t', '  ').trimRight();
  }

  List<String> normalizeAll(List<String> lines) {
    final output = <String>[];
    for (final line in lines) {
      final normalized = normalizeLine(line);
      if (normalized.isEmpty) {
        continue;
      }
      output.add(normalized);
    }
    return output;
  }

  String summarizeIssues(List<String> issues) {
    if (issues.isEmpty) {
      return 'No actionable issues.';
    }

    final buffer = StringBuffer();
    for (var i = 0; i < issues.length; i += 1) {
      buffer.writeln('${i + 1}. ${issues[i]}');
    }
    return buffer.toString().trimRight();
  }

  String buildFindingTitle(String path, int line) {
    return '$path:$line';
  }
}
