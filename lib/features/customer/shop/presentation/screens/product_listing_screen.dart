import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/utils/helpers/debounce_helper.dart';
import 'package:eyewear_shop/data/models/product_model.dart';
import '../providers/shop_providers.dart';

class ProductListingScreen extends ConsumerStatefulWidget {
  const ProductListingScreen({super.key});

  @override
  ConsumerState<ProductListingScreen> createState() =>
      _ProductListingScreenState();
}

class _ProductListingScreenState extends ConsumerState<ProductListingScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final Debouncer _debouncer = Debouncer(
    delay: const Duration(milliseconds: 500),
  );

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(productListProvider.notifier).loadInitial();
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(productListProvider.notifier).loadMore();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  String _formatPrice(double value) {
    final parts = value.toStringAsFixed(0).split('');
    final buffer = StringBuffer();
    for (int i = 0; i < parts.length; i++) {
      if (i > 0 && (parts.length - i) % 3 == 0) buffer.write(',');
      buffer.write(parts[i]);
    }
    return 'PKR ${buffer.toString()}';
  }

  @override
  Widget build(BuildContext context) {
    final productState = ref.watch(productListProvider);
    final isListView = ref.watch(listViewModeProvider);
    final filters = ref.watch(productFiltersProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.allProducts,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _showFilterBottomSheet(context),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.tune_rounded, size: 24),
                if (filters.isNotEmpty)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              ref.read(listViewModeProvider.notifier).state = !isListView;
            },
            icon: Icon(
              isListView ? Icons.grid_view_rounded : Icons.view_list_rounded,
              size: 24,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(context),
          if (filters.isNotEmpty) _buildActiveFilters(context, filters),
          _buildResultsCount(productState),
          Expanded(
            child: _buildProductContent(context, productState, isListView),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          _debouncer.run(() {
            ref.read(productListProvider.notifier).updateSearchQuery(value);
          });
        },
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context)!.search,
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          prefixIcon: const Icon(Icons.search_rounded, size: 22),
          prefixIconColor: Colors.grey.shade500,
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                    ref
                        .read(productListProvider.notifier)
                        .updateSearchQuery('');
                  },
                  icon: const Icon(Icons.clear_rounded, size: 20),
                )
              : null,
          filled: true,
          fillColor: Colors.grey.shade50,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      ),
    );
  }

  Widget _buildActiveFilters(BuildContext context, ProductFilters filters) {
    final labels = filters.activeFilterLabels;
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: labels.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return Chip(
            label: Text(
              labels[index],
              style: AppTextStyles.labelMedium(context).copyWith(
                color: AppColors.primary,
              ),
            ),
            deleteIcon: const Icon(Icons.close_rounded, size: 16),
            onDeleted: () {
              final current = ref.read(productFiltersProvider);
              switch (index) {
                case 0 when current.category != null:
                  ref.read(productFiltersProvider.notifier).state =
                      current.copyWith(clearCategory: true);
                  break;
                case 0 when current.frameShape != null:
                  ref.read(productFiltersProvider.notifier).state =
                      current.copyWith(clearFrameShape: true);
                  break;
                case 0 when current.gender != null:
                  ref.read(productFiltersProvider.notifier).state =
                      current.copyWith(clearGender: true);
                  break;
                default:
                  ref.read(productFiltersProvider.notifier).state =
                      const ProductFilters();
              }
              ref.read(productListProvider.notifier).updateFilters(
                    ref.read(productFiltersProvider),
                  );
            },
            backgroundColor: AppColors.primary.withOpacity(0.08),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: AppColors.primary.withOpacity(0.2),
              ),
            ),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          );
        },
      ),
    );
  }

  Widget _buildResultsCount(ProductListState state) {
    if (state.isLoading) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Text(
            '${state.products.length} ${AppLocalizations.of(context)!.productsFound}',
            style: AppTextStyles.bodySmall(context).copyWith(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductContent(
    BuildContext context,
    ProductListState state,
    bool isListView,
  ) {
    if (state.isLoading) {
      return isListView
          ? _buildListShimmer()
          : const _GridShimmer(itemCount: 6);
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 64, color: AppColors.error),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.error,
              style: AppTextStyles.headlineSmall(context),
            ),
            const SizedBox(height: 8),
            Text(
              state.error!,
              style: AppTextStyles.bodyMedium(context).copyWith(
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () =>
                  ref.read(productListProvider.notifier).refresh(),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(AppLocalizations.of(context)!.retry),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (state.products.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_off_rounded,
                size: 64,
                color: AppColors.primary.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              AppLocalizations.of(context)!.noResultsFound,
              style: AppTextStyles.headlineSmall(context),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.tryDifferentFilters,
              style: AppTextStyles.bodyMedium(context).copyWith(
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                ref.read(productFiltersProvider.notifier).state =
                    const ProductFilters();
                ref.read(productListProvider.notifier).updateFilters(
                      const ProductFilters(),
                    );
              },
              icon: const Icon(Icons.filter_alt_off_rounded, size: 18),
              label: Text(AppLocalizations.of(context)!.clearFilters),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () => ref.read(productListProvider.notifier).refresh(),
      child: isListView
          ? _buildListView(context, state)
          : _buildGridView(context, state),
    );
  }

  Widget _buildGridView(BuildContext context, ProductListState state) {
    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.58,
      ),
      itemCount: state.products.length + (state.isLoadingMore ? 2 : 0),
      itemBuilder: (context, index) {
        if (index >= state.products.length) {
          return _buildGridShimmerItem();
        }
        final product = state.products[index];
        return _buildGridProductCard(context, product);
      },
    );
  }

  Widget _buildListView(BuildContext context, ProductListState state) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: state.products.length + (state.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= state.products.length) {
          return _buildListShimmerItem();
        }
        final product = state.products[index];
        return _buildListProductCard(context, product);
      },
    );
  }

  Widget _buildGridProductCard(BuildContext context, ProductModel product) {
    final imageUrl =
        product.images.isNotEmpty ? product.images.first : '';
    final stock = product.stock.quantity;

    return GestureDetector(
      onTap: () => context.push('/shop/${product.id}'),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: imageUrl,
                    memCacheWidth: 300,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppColors.primary.withOpacity(0.05),
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.primary.withOpacity(0.05),
                      child: const Icon(
                        Icons.visibility_outlined,
                        size: 48,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: _buildStockBadge(context, stock),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.brand,
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: AppColors.primary.withOpacity(0.7),
                        letterSpacing: 0.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      product.name,
                      style: AppTextStyles.titleMedium(context),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            _formatPrice(product.basePrice),
                            style: AppTextStyles.priceTag(context),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        GestureDetector(
                          onTap: stock > 0
                              ? () => context.push('/shop/${product.id}')
                              : null,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: stock > 0
                                  ? AppColors.primary
                                  : Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.view_in_ar_outlined,
                              color:
                                  stock > 0 ? Colors.white : Colors.grey,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListProductCard(BuildContext context, ProductModel product) {
    final imageUrl =
        product.images.isNotEmpty ? product.images.first : '';
    final stock = product.stock.quantity;

    return GestureDetector(
      onTap: () => context.push('/shop/${product.id}'),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                memCacheWidth: 200,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: 100,
                  height: 100,
                  color: AppColors.primary.withOpacity(0.05),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  width: 100,
                  height: 100,
                  color: AppColors.primary.withOpacity(0.05),
                  child: const Icon(
                    Icons.visibility_outlined,
                    size: 36,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.brand,
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: AppColors.primary.withOpacity(0.7),
                      letterSpacing: 0.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product.name,
                    style: AppTextStyles.titleMedium(context),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _buildStockBadge(context, stock),
                      const Spacer(),
                      Text(
                        _formatPrice(product.basePrice),
                        style: AppTextStyles.priceTag(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStockBadge(BuildContext context, int stock) {
    Color bgColor;
    String label;

    if (stock <= 0) {
      bgColor = AppColors.outOfStock;
      label = AppLocalizations.of(context)!.outOfStock;
    } else if (stock <= 5) {
      bgColor = AppColors.lowStock;
      label = AppLocalizations.of(context)!.lowStock;
    } else {
      bgColor = AppColors.inStock;
      label = AppLocalizations.of(context)!.inStock;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildListShimmer() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: 6,
      itemBuilder: (context, index) => _buildListShimmerItem(),
    );
  }

  Widget _buildListShimmerItem() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 10,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: 14,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 16,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridShimmerItem() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 10,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 14,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 16,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    final currentFilters = ref.read(productFiltersProvider);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return _FilterBottomSheetContent(
          initialFilters: currentFilters,
          onApply: (filters) {
            ref.read(productFiltersProvider.notifier).state = filters;
            ref.read(productListProvider.notifier).updateFilters(filters);
          },
        );
      },
    );
  }
}

class _FilterBottomSheetContent extends StatefulWidget {
  const _FilterBottomSheetContent({
    required this.initialFilters,
    required this.onApply,
  });

  final ProductFilters initialFilters;
  final ValueChanged<ProductFilters> onApply;

  @override
  State<_FilterBottomSheetContent> createState() =>
      _FilterBottomSheetContentState();
}

class _FilterBottomSheetContentState
    extends State<_FilterBottomSheetContent> {
  late String? _selectedCategory;
  late String? _selectedFrameShape;
  late String? _selectedGender;
  late RangeValues _priceRange;
  late double _minPrice;
  late double _maxPrice;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialFilters.category;
    _selectedFrameShape = widget.initialFilters.frameShape;
    _selectedGender = widget.initialFilters.gender;
    _minPrice = widget.initialFilters.minPrice ?? 0;
    _maxPrice = widget.initialFilters.maxPrice ?? 50000;
    _priceRange = RangeValues(_minPrice, _maxPrice);
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.filter,
                    style: AppTextStyles.headlineMedium(context),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _selectedCategory = null;
                        _selectedFrameShape = null;
                        _selectedGender = null;
                        _priceRange = const RangeValues(0, 50000);
                        _minPrice = 0;
                        _maxPrice = 50000;
                      });
                    },
                    child: Text(
                      AppLocalizations.of(context)!.clearFilters,
                      style: AppTextStyles.labelLarge(context).copyWith(
                        color: AppColors.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildCategorySection(context),
                  const SizedBox(height: 24),
                  _buildPriceRangeSection(context),
                  const SizedBox(height: 24),
                  _buildFrameShapeSection(context),
                  const SizedBox(height: 24),
                  _buildGenderSection(context),
                  const SizedBox(height: 32),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    final filters = ProductFilters(
                      category: _selectedCategory,
                      minPrice: _minPrice > 0 ? _minPrice : null,
                      maxPrice: _maxPrice < 50000 ? _maxPrice : null,
                      frameShape: _selectedFrameShape,
                      gender: _selectedGender,
                    );
                    widget.onApply(filters);
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.apply,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategorySection(BuildContext context) {
    final categories = [
      AppLocalizations.of(context)!.allCategories,
      'Sunglasses',
      'Reading Glasses',
      'Computer Glasses',
      'Sports Glasses',
      'Kids Glasses',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.category,
          style: AppTextStyles.titleLarge(context),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: categories.map((cat) {
            final isSelected = cat == AppLocalizations.of(context)!.allCategories
                ? _selectedCategory == null
                : _selectedCategory == cat;
            return ChoiceChip(
              label: Text(cat),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategory =
                      cat == AppLocalizations.of(context)!.allCategories
                          ? null
                          : cat;
                });
              },
              selectedColor: AppColors.primary,
              labelStyle: AppTextStyles.labelMedium(context).copyWith(
                color: isSelected ? Colors.white : null,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPriceRangeSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.priceRange,
          style: AppTextStyles.titleLarge(context),
        ),
        const SizedBox(height: 12),
        RangeSlider(
          values: _priceRange,
          min: 0,
          max: 50000,
          divisions: 100,
          activeColor: AppColors.primary,
          inactiveColor: AppColors.primary.withOpacity(0.15),
          labels: RangeLabels(
            'PKR ${_priceRange.start.toInt()}',
            'PKR ${_priceRange.end.toInt()}',
          ),
          onChanged: (values) {
            setState(() {
              _priceRange = values;
              _minPrice = values.start;
              _maxPrice = values.end;
            });
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'PKR ${_minPrice.toInt()}',
              style: AppTextStyles.bodySmall(context).copyWith(
                color: Colors.grey.shade600,
              ),
            ),
            Text(
              'PKR ${_maxPrice.toInt()}',
              style: AppTextStyles.bodySmall(context).copyWith(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFrameShapeSection(BuildContext context) {
    final shapes = [
      AppLocalizations.of(context)!.allShapes,
      AppLocalizations.of(context)!.rectangle,
      AppLocalizations.of(context)!.round,
      AppLocalizations.of(context)!.square,
      AppLocalizations.of(context)!.catEye,
      AppLocalizations.of(context)!.aviator,
      AppLocalizations.of(context)!.wayfarer,
      AppLocalizations.of(context)!.oval,
      AppLocalizations.of(context)!.rimless,
      AppLocalizations.of(context)!.semiRimless,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.frameShape,
          style: AppTextStyles.titleLarge(context),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: shapes.map((shape) {
            final isSelected = shape == AppLocalizations.of(context)!.allShapes
                ? _selectedFrameShape == null
                : _selectedFrameShape == shape;
            return ChoiceChip(
              label: Text(shape),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedFrameShape =
                      shape == AppLocalizations.of(context)!.allShapes
                          ? null
                          : shape;
                });
              },
              selectedColor: AppColors.primary,
              labelStyle: AppTextStyles.labelMedium(context).copyWith(
                color: isSelected ? Colors.white : null,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildGenderSection(BuildContext context) {
    final genders = [
      AppLocalizations.of(context)!.allGenders,
      AppLocalizations.of(context)!.men,
      AppLocalizations.of(context)!.women,
      AppLocalizations.of(context)!.unisex,
      AppLocalizations.of(context)!.kids,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.gender,
          style: AppTextStyles.titleLarge(context),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: genders.map((g) {
            final isSelected = g == AppLocalizations.of(context)!.allGenders
                ? _selectedGender == null
                : _selectedGender == g;
            return ChoiceChip(
              label: Text(g),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedGender =
                      g == AppLocalizations.of(context)!.allGenders
                          ? null
                          : g;
                });
              },
              selectedColor: AppColors.primary,
              labelStyle: AppTextStyles.labelMedium(context).copyWith(
                color: isSelected ? Colors.white : null,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _GridShimmer extends StatelessWidget {
  const _GridShimmer({this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.58,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) => _buildGridShimmerItem(),
    );
  }

  Widget _buildGridShimmerItem() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 10,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 14,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 16,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
