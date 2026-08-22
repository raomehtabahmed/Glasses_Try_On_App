import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eyewear_shop/data/models/product_model.dart';
import 'package:eyewear_shop/data/models/banner_model.dart';
import 'package:eyewear_shop/data/repositories/product_repository.dart';
import 'package:eyewear_shop/data/repositories/banner_repository.dart';

final _productRepository = ProductRepository();
final _bannerRepository = BannerRepository();

final featuredProductsProvider = FutureProvider<List<ProductModel>>((ref) async {
  return _productRepository.getFeaturedProducts(limit: 10);
});

final newArrivalsProvider = FutureProvider<List<ProductModel>>((ref) async {
  return _productRepository.getNewArrivals(limit: 10);
});

final categoriesProvider = Provider<List<String>>((ref) {
  return const [
    'Sunglasses',
    'Eyeglasses',
    'Lenses',
    'Accessories',
  ];
});

final bannersProvider = FutureProvider<List<BannerModel>>((ref) async {
  return _bannerRepository.getActiveBanners();
});

final homeSearchProvider = StateProvider<String>((ref) => '');

final filteredProductsByCategory =
    FutureProvider.family<List<ProductModel>, String>((ref, category) async {
  final result = await _productRepository.getProductsByCategory(category);
  return result.products;
});
