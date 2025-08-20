/// Data structure for drag and drop operations
class DragDropData {
  /// The content being dragged
  final dynamic content;

  /// Additional metadata for the drag operation
  final Map<String, dynamic> metadata;

  /// Timestamp when the drag operation started
  final DateTime timestamp;

  /// Source widget identifier
  final String? sourceId;

  DragDropData({
    required this.content,
    this.metadata = const {},
    DateTime? timestamp,
    this.sourceId,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Creates a copy with updated values
  DragDropData copyWith({
    dynamic content,
    Map<String, dynamic>? metadata,
    DateTime? timestamp,
    String? sourceId,
  }) {
    return DragDropData(
      content: content ?? this.content,
      metadata: metadata ?? this.metadata,
      timestamp: timestamp ?? this.timestamp,
      sourceId: sourceId ?? this.sourceId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DragDropData &&
        other.content == content &&
        other.metadata == metadata &&
        other.timestamp == timestamp &&
        other.sourceId == sourceId;
  }

  @override
  int get hashCode {
    return Object.hash(content, metadata, timestamp, sourceId);
  }

  @override
  String toString() {
    return 'DragDropData(content: $content, metadata: $metadata, timestamp: $timestamp, sourceId: $sourceId)';
  }
}
