import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/empty_state.dart';
import 'package:eyewear_shop/core/widgets/shimmer_loader.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/features/admin/inventory/presentation/providers/inventory_providers.dart';
import 'package:eyewear_shop/data/models/product_model.dart';

class InventoryListScreen extends ConsumerStatefulWidget {
  const InventoryListScreen({super.key});

  @override
  ConsumerState<InventoryListScreen> createState() => _InventoryListScreenState();
}

class _InventoryListScreenState extends ConsumerState<InventoryListScreen> {
  final _searchController = TextEditingController();
  String? _selectedCategory;
  bool? _selectedPublished;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filter = InventoryFilter(
      category: _selectedCategory,
      isPublished: _selectedPublished,
      searchQuery: _searchController.text,
    );
    final productsAsync = ref.watch(inventoryListProvider(filter));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).manageInventory,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_outlined),
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/admin/add-product'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: Text(
          AppLocalizations.of(context).addProduct,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context).search,
                prefixIcon: const Icon(Icons.search, size: 20),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                  borderSide:
                      const BorderSide(color: AppColors.primary, width: 1.5),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          if (_selectedCategory != null || _selectedPublished != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  if (_selectedCategory != null)
                    Chip(
                      label: Text(_selectedCategory!),
                      deleteIcon: const Icon(Icons.close, size: 16),
                      onDeleted: () => setState(() => _selectedCategory = null),
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                    ),
                  if (_selectedCategory != null && _selectedPublished != null)
                    const SizedBox(width: 8),
                  if (_selectedPublished != null)
                    Chip(
                      label: Text(_selectedPublished!
                          ? AppLocalizations.of(context).published
                          : AppLocalizations.of(context).draft),
                      deleteIcon: const Icon(Icons.close, size: 16),
                      onDeleted: () =>
                          setState(() => _selectedPublished = null),
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                    ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => setState(() {
                      _selectedCategory = null;
                      _selectedPublished = null;
                    }),
                    child: Text(AppLocalizations.of(context).clearFilters),
                  ),
                ],
              ),
            ),
          Expanded(
            child: productsAsync.when(
              loading: () => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: 6,
                itemBuilder: (_, __) => const ShimmerListTile(),
              ),
              error: (e, _) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 48, color: AppColors.error),
                    const SizedBox(height: 16),
                    Text(AppLocalizations.of(context).genericError),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => ref.invalidate(inventoryListProvider),
                      child: Text(AppLocalizations.of(context).retry),
                    ),
                  ],
                ),
              ),
              data: (results) {
                if (results.products.isEmpty) {
                  return EmptyState(
                    icon: Icons.inventory_2_outlined,
                    title: AppLocalizations.of(context).noProducts,
                    subtitle: AppLocalizations.of(context).noProductsSubtitle,
                    actionLabel: AppLocalizations.of(context).addProduct,
                    onAction: () => context.push('/admin/add-product'),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                  itemCount: results.products.length,
                  itemBuilder: (context, index) {
                    final product = results.products[index];
                    return _InventoryProductTile(
                      product: product,
                      onDelete: () => _confirmDelete(product),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            24,
            24,
            MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context).filter,
                style: AppTextStyles.headlineSmall(context),
              ),
              const SizedBox(height: 20),
              Text(
                AppLocalizations.of(context).category,
                style: AppTextStyles.titleMedium(context),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final cat in ['Sunglasses', 'Eyeglasses', 'Lenses', 'Accessories'])
                    ChoiceChip(
                      label: Text(cat),
                      selected: _selectedCategory == cat,
                      onSelected: (selected) {
                        setSheetState(() {
                          _selectedCategory = selected ? cat : null;
                        });
                        setState(() {
                          _selectedCategory = selected ? cat : null;
                        });
                      },
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                AppLocalizations.of(context).published,
                style: AppTextStyles.titleMedium(context),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  ChoiceChip(
                    label: Text(AppLocalizations.of(context).yes),
                    selected: _selectedPublished == true,
                    onSelected: (selected) {
                      setSheetState(() {
                        _selectedPublished = selected ? true : null;
                      });
                      setState(() {
                        _selectedPublished = selected ? true : null;
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text(AppLocalizations.of(context).no),
                    selected: _selectedPublished == false,
                    onSelected: (selected) {
                      setSheetState(() {
                        _selectedPublished = selected ? false : null;
                      });
                      setState(() {
                        _selectedPublished = selected ? false : null;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(AppLocalizations.of(context).done),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmDelete(ProductModel product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).deleteProduct),
        content: Text(AppLocalizations.of(context).deleteProductConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await ref.read(deleteProductProvider(product.id).future);
              ref.invalidate(inventoryListProvider);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context).productDeleted,
                    ),
                  ),
                );
              }
            },
            child: Text(
              AppLocalizations.of(context).delete,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}

class _InventoryProductTile extends StatelessWidget {
  const _InventoryProductTile({
    required this.product,
    required this.onDelete,
  });

  final ProductModel product;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isLowStock =
        product.stock.quantity <= product.stock.lowStockThreshold;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 52,
            height: 52,
            color: Colors.grey.shade200,
            child: product.images.isNotEmpty
                ? Image.network(
                    product.images.first,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.image_outlined,
                      color: Colors.grey.shade400,
                    ),
                  )
                : Icon(Icons.image_outlined, color: Colors.grey.shade400),
          ),
        ),
        title: Text(
          product.name,
          style: AppTextStyles.titleMedium(context),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text(
              '${product.brand} · ${product.category}',
              style: AppTextStyles.bodySmall(context).copyWith(
                color: Colors.grey.shade500,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: isLowStock
                        ? AppColors.error.withOpacity(0.1)
                        : AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${product.stock.quantity} ${AppLocalizations.of(context).stockQuantity}',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: isLowStock ? AppColors.error : AppColors.success,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: product.isPublished
                        ? AppColors.success.withOpacity(0.1)
                        : Colors.grey.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    product.isPublished
                        ? AppLocalizations.of(context).published
                        : AppLocalizations.of(context).draft,
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color:
                          product.isPublished ? AppColors.success : Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  const Icon(Icons.edit_outlined, size: 18),
                  const SizedBox(width: 8),
                  Text(AppLocalizations.of(context).edit),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  const Icon(Icons.delete_outline, size: 18,
                      color: AppColors.error),
                  const SizedBox(width: 8),
                  Text(
                    AppLocalizations.of(context).delete,
                    style: const TextStyle(color: AppColors.error),
                  ),
                ],
              ),
            ),
          ],
          onSelected: (value) {
            if (value == 'edit') {
              context.push('/admin/edit-product/${product.id}');
            } else if (value == 'delete') {
              onDelete();
            }
          },
        ),
        onTap: () => context.push('/admin/edit-product/${product.id}'),
      ),
    );
  }
}
