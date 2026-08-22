import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eyewear_shop/data/models/product_model.dart';
import 'package:eyewear_shop/data/repositories/product_repository.dart';

class InventoryFilter {
  final String? category;
  final bool? isPublished;
  final String searchQuery;

  const InventoryFilter({
    this.category,
    this.isPublished,
    this.searchQuery = '',
  });

  InventoryFilter copyWith({
    String? category,
    bool? isPublished,
    String? searchQuery,
  }) {
    return InventoryFilter(
      category: category ?? this.category,
      isPublished: isPublished ?? this.isPublished,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

final inventoryListProvider =
    FutureProvider.family<ProductResults, InventoryFilter>((ref, filter) async {
  final repo = ProductRepository();
  return repo.getProducts(
    category: filter.category,
    searchQuery: filter.searchQuery,
    pageSize: 20,
  );
});

final productToEditProvider = StateProvider<ProductModel?>((ref) => null);

final uploadImagesProvider =
    FutureProvider.family<List<String>, List<File>>((ref, files) async {
  return [];
});

final addProductProvider =
    FutureProvider.family<bool, ProductModel>((ref, product) async {
  final repo = ProductRepository();
  await repo.addProduct(product);
  return true;
});

final updateProductProvider =
    FutureProvider.family<bool, ProductModel>((ref, product) async {
  final repo = ProductRepository();
  await repo.updateProduct(product);
  return true;
});

final deleteProductProvider =
    FutureProvider.family<bool, String>((ref, productId) async {
  final repo = ProductRepository();
  await repo.deleteProduct(productId);
  return true;
});

final inventorySearchProvider = StateProvider<String>((ref) => '');
final inventoryCategoryFilterProvider = StateProvider<String?>((ref) => null);
final inventoryPublishedFilterProvider = StateProvider<bool?>((ref) => null);
