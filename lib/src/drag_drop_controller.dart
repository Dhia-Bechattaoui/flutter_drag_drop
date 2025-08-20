import 'drag_drop_data.dart';

/// Controller for managing drag and drop operations
class DragDropController {
  /// Current drag data
  DragDropData? _currentDragData;

  /// Whether a drag operation is currently active
  bool _isDragging = false;

  /// Source widget identifier
  String? _sourceId;

  /// Listeners for drag state changes
  final List<Function(bool)> _dragStateListeners = [];

  /// Listeners for drag data changes
  final List<Function(DragDropData?)> _dragDataListeners = [];

  /// Get current drag data
  DragDropData? get currentDragData => _currentDragData;

  /// Get whether currently dragging
  bool get isDragging => _isDragging;

  /// Get source widget identifier
  String? get sourceId => _sourceId;

  /// Start a drag operation
  void startDrag(DragDropData data, {String? sourceId}) {
    _currentDragData = data;
    _sourceId = sourceId;
    _isDragging = true;
    _notifyDragStateListeners();
    _notifyDragDataListeners();
  }

  /// End a drag operation
  void endDrag() {
    _currentDragData = null;
    _sourceId = null;
    _isDragging = false;
    _notifyDragStateListeners();
    _notifyDragDataListeners();
  }

  /// Update drag data
  void updateDragData(DragDropData data) {
    _currentDragData = data;
    _notifyDragDataListeners();
  }

  /// Add drag state listener
  void addDragStateListener(Function(bool) listener) {
    _dragStateListeners.add(listener);
  }

  /// Remove drag state listener
  void removeDragStateListener(Function(bool) listener) {
    _dragStateListeners.remove(listener);
  }

  /// Add drag data listener
  void addDragDataListener(Function(DragDropData?) listener) {
    _dragDataListeners.add(listener);
  }

  /// Remove drag data listener
  void removeDragDataListener(Function(DragDropData?) listener) {
    _dragDataListeners.remove(listener);
  }

  /// Notify drag state listeners
  void _notifyDragStateListeners() {
    for (final listener in _dragStateListeners) {
      listener(_isDragging);
    }
  }

  /// Notify drag data listeners
  void _notifyDragDataListeners() {
    for (final listener in _dragDataListeners) {
      listener(_currentDragData);
    }
  }

  /// Dispose the controller
  void dispose() {
    _dragStateListeners.clear();
    _dragDataListeners.clear();
    _currentDragData = null;
    _isDragging = false;
    _sourceId = null;
  }
}
