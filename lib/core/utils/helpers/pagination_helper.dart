import 'package:cloud_firestore/cloud_firestore.dart';

class PaginationHelper<T> {
  final Future<List<T>> Function(DocumentSnapshot? lastDocument, int limit) fetchFunction;
  final int pageSize;
  final int maxPageSize;

  List<T> _items = [];
  DocumentSnapshot? _lastDocument;
  bool _isLoading = false;
  bool _hasMore = true;

  PaginationHelper({
    required this.fetchFunction,
    this.pageSize = 20,
    this.maxPageSize = 50,
  });

  List<T> get items => List.unmodifiable(_items);
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  int get itemCount => _items.length;

  Future<void> loadInitial() async {
    _items = [];
    _lastDocument = null;
    _hasMore = true;
    await next();
  }

  Future<bool> next() async {
    if (_isLoading || !_hasMore) return false;

    _isLoading = true;

    try {
      final limit = pageSize.clamp(1, maxPageSize);
      final newItems = await fetchFunction(_lastDocument, limit);

      if (newItems.isEmpty || newItems.length < limit) {
        _hasMore = false;
      }

      _items = [..._items, ...newItems];

      return newItems.isNotEmpty;
    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
    }
  }

  void reset() {
    _items = [];
    _lastDocument = null;
    _isLoading = false;
    _hasMore = true;
  }

  void updateLastDocument(DocumentSnapshot doc) {
    _lastDocument = doc;
  }

  void addItem(T item) {
    _items = [..._items, item];
  }

  void removeItem(T item) {
    _items = _items.where((e) => e != item).toList();
  }

  void updateItem(int index, T item) {
    if (index >= 0 && index < _items.length) {
      final updated = List<T>.from(_items);
      updated[index] = item;
      _items = updated;
    }
  }

  void clear() {
    _items = [];
    _lastDocument = null;
    _isLoading = false;
    _hasMore = true;
  }
}
