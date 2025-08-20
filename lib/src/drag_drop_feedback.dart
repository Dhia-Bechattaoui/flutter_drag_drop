/// Visual feedback configuration for drag and drop operations
class DragDropFeedback {
  /// Color to highlight the drop zone (as hex string)
  final String? highlightColor;

  /// Scale factor for the drop zone
  final double scale;

  /// Opacity for the drop zone
  final double opacity;

  /// Border color for the drop zone (as hex string)
  final String? borderColor;

  /// Border width for the drop zone
  final double borderWidth;

  /// Animation duration for feedback changes (in milliseconds)
  final int animationDurationMs;

  /// Animation curve name for feedback changes
  final String animationCurve;

  const DragDropFeedback({
    this.highlightColor,
    this.scale = 1.0,
    this.opacity = 1.0,
    this.borderColor,
    this.borderWidth = 1.0,
    this.animationDurationMs = 200,
    this.animationCurve = 'easeInOut',
  });

  /// Creates a copy with updated values
  DragDropFeedback copyWith({
    String? highlightColor,
    double? scale,
    double? opacity,
    String? borderColor,
    double? borderWidth,
    int? animationDurationMs,
    String? animationCurve,
  }) {
    return DragDropFeedback(
      highlightColor: highlightColor ?? this.highlightColor,
      scale: scale ?? this.scale,
      opacity: opacity ?? this.opacity,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      animationDurationMs: animationDurationMs ?? this.animationDurationMs,
      animationCurve: animationCurve ?? this.animationCurve,
    );
  }

  /// Default feedback for drag enter
  static const DragDropFeedback enter = DragDropFeedback(
    highlightColor: '#1A2196F3',
    scale: 1.02,
    borderColor: '#FF2196F3',
    borderWidth: 2.0,
  );

  /// Default feedback for drag leave
  static const DragDropFeedback leave = DragDropFeedback(
    highlightColor: null,
    scale: 1.0,
    borderColor: null,
    borderWidth: 1.0,
  );

  /// Default feedback for valid drop
  static const DragDropFeedback valid = DragDropFeedback(
    highlightColor: '#1A4CAF50',
    scale: 1.05,
    borderColor: '#FF4CAF50',
    borderWidth: 3.0,
  );

  /// Default feedback for invalid drop
  static const DragDropFeedback invalid = DragDropFeedback(
    highlightColor: '#1AF44336',
    scale: 0.98,
    borderColor: '#FFF44336',
    borderWidth: 2.0,
  );
}
