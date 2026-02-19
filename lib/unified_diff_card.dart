class UnifiedDiffCard {
  const UnifiedDiffCard({
    required this.path,
    required this.header,
    required this.patch,
  });

  final String path;
  final String header;
  final String patch;

  String shortHeader() {
    if (header.length <= 80) {
      return header;
    }
    return '${header.substring(0, 77)}...';
  }
}
