import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../data/models/product_model.dart';
import '../../../../../data/repositories/product_repository.dart';

class ProductFilters {
  final String? category;
  final double? minPrice;
  final double? maxPrice;
  final String? frameShape;
  final String? gender;

  const ProductFilters({
    this.category,
    this.minPrice,
    this.maxPrice,
    this.frameShape,
    this.gender,
  });

  ProductFilters copyWith({
    String? category,
    double? minPrice,
    double? maxPrice,
    String? frameShape,
    String? gender,
    bool clearCategory = false,
    bool clearMinPrice = false,
    bool clearMaxPrice = false,
    bool clearFrameShape = false,
    bool clearGender = false,
  }) {
    return ProductFilters(
      category: clearCategory ? null : (category ?? this.category),
      minPrice: clearMinPrice ? null : (minPrice ?? this.minPrice),
      maxPrice: clearMaxPrice ? null : (maxPrice ?? this.maxPrice),
      frameShape: clearFrameShape ? null : (frameShape ?? this.frameShape),
      gender: clearGender ? null : (gender ?? this.gender),
    );
  }

  bool get isEmpty =>
      category == null &&
      minPrice == null &&
      maxPrice == null &&
      frameShape == null &&
      gender == null;

  bool get isNotEmpty => !isEmpty;

  List<String> get activeFilterLabels {
    final labels = <String>[];
    if (category != null) labels.add(category!);
    if (frameShape != null) labels.add(frameShape!);
    if (gender != null) labels.add(gender!);
    if (minPrice != null || maxPrice != null) {
      final min = minPrice?.toInt() ?? 0;
      final max = maxPrice?.toInt() ?? '∞';
      labels.add('PKR $min - $max');
    }
    return labels;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductFilters &&
        other.category == category &&
        other.minPrice == minPrice &&
        other.maxPrice == maxPrice &&
        other.frameShape == frameShape &&
        other.gender == gender;
  }

  @override
  int get hashCode => Object.hash(category, minPrice, maxPrice, frameShape, gender);
}

class ProductListState {
  final List<ProductModel> products;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;

  const ProductListState({
    this.products = const [],
    this.hasMore = true,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
  });

  ProductListState copyWith({
    List<ProductModel>? products,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    bool clearError = false,
  }) {
    return ProductListState(
      products: products ?? this.products,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class ProductListNotifier extends StateNotifier<ProductListState> {
  final ProductRepository _repository = ProductRepository();
  DocumentSnapshot? _lastDocument;
  ProductFilters _filters;
  String _searchQuery;

  ProductListNotifier()
      : _filters = const ProductFilters(),
        _searchQuery = '',
        super(const ProductListState());

  ProductFilters get filters => _filters;
  String get searchQuery => _searchQuery;

  Future<void> loadInitial({ProductFilters? filters, String? searchQuery}) async {
    if (filters != null) _filters = filters;
    if (searchQuery != null) _searchQuery = searchQuery;

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      _lastDocument = null;
      final result = await _repository.getProducts(
        category: _filters.category,
        minPrice: _filters.minPrice,
        maxPrice: _filters.maxPrice,
        frameShape: _filters.frameShape,
        gender: _filters.gender,
        searchQuery: _searchQuery,
      );
      _lastDocument = result.lastDocument;
      state = ProductListState(
        products: result.products,
        hasMore: result.hasMore,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;

    state = state.copyWith(isLoadingMore: true);
    try {
      final result = await _repository.getProducts(
        category: _filters.category,
        minPrice: _filters.minPrice,
        maxPrice: _filters.maxPrice,
        frameShape: _filters.frameShape,
        gender: _filters.gender,
        searchQuery: _searchQuery,
        lastDocument: _lastDocument,
      );
      _lastDocument = result.lastDocument;
      state = state.copyWith(
        products: [...state.products, ...result.products],
        hasMore: result.hasMore,
        isLoadingMore: false,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }

  Future<void> refresh() async {
    await loadInitial(filters: _filters, searchQuery: _searchQuery);
  }

  void updateFilters(ProductFilters filters) {
    _filters = filters;
    loadInitial(filters: filters);
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    loadInitial(searchQuery: query);
  }
}

// ── Providers ─────────────────────────────────────────────────────────

final productFiltersProvider =
    StateProvider<ProductFilters>((ref) => const ProductFilters());

final searchQueryProvider = StateProvider<String>((ref) => '');

final listViewModeProvider = StateProvider<bool>((ref) => false);

final selectedLensOptionProvider = StateProvider<String?>((ref) => null);

final productListProvider =
    StateNotifierProvider<ProductListNotifier, ProductListState>((ref) {
  return ProductListNotifier();
});

final productDetailProvider =
    FutureProvider.family<ProductModel, String>((ref, productId) async {
  final repository = ProductRepository();
  return repository.getProductById(productId);
});

final relatedProductsProvider =
    FutureProvider.family<List<ProductModel>, String>((ref, category) async {
  final repository = ProductRepository();
  final result = await repository.getProductsByCategory(category, pageSize: 10);
  return result.products;
});
