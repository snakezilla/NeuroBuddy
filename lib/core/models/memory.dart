class MemoryEntry {
  const MemoryEntry({
    required this.role,
    required this.content,
    required this.timestamp,
  });

  final String role;
  final String content;
  final DateTime timestamp;
}
