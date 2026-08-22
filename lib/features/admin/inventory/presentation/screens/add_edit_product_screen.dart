import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/custom_text_field.dart';
import 'package:eyewear_shop/core/widgets/custom_dropdown.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/features/admin/inventory/presentation/providers/inventory_providers.dart';
import 'package:eyewear_shop/data/models/product_model.dart';

class AddEditProductScreen extends ConsumerStatefulWidget {
  const AddEditProductScreen({super.key, this.productId});

  final String? productId;

  @override
  ConsumerState<AddEditProductScreen> createState() =>
      _AddEditProductScreenState();
}

class _AddEditProductScreenState extends ConsumerState<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _brandController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();
  final _skuController = TextEditingController();
  final _lowStockThresholdController = TextEditingController();
  final _frameAssetController = TextEditingController();

  String? _selectedCategory;
  String? _selectedFrameShape;
  String? _selectedGender;
  bool _isPublished = false;
  List<LensOption> _lensOptions = [];
  final List<File> _newImages = [];
  List<String> _existingImages = [];
  bool _isSaving = false;

  bool get _isEditMode => widget.productId != null;

  @override
  void initState() {
    super.initState();
    if (_isEditMode) {
      _loadProduct();
    }
  }

  Future<void> _loadProduct() async {
    // In a real app, fetch product by ID
  }

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _skuController.dispose();
    _lowStockThresholdController.dispose();
    _frameAssetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditMode
              ? AppLocalizations.of(context).editProduct
              : AppLocalizations.of(context).addProduct,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: false,
        actions: [
          if (_isEditMode)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.error),
              onPressed: _confirmDeleteProduct,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildImagesSection(),
            const SizedBox(height: 20),
            _buildBasicInfoSection(),
            const SizedBox(height: 20),
            _buildPricingSection(),
            const SizedBox(height: 20),
            _buildCategorySection(),
            const SizedBox(height: 20),
            _buildLensOptionsSection(),
            const SizedBox(height: 20),
            _buildTryOnSection(),
            const SizedBox(height: 20),
            _buildPublishSection(),
            const SizedBox(height: 24),
            _buildSaveButton(),
            if (_isEditMode) ...[
              const SizedBox(height: 12),
              _buildDeleteButton(),
            ],
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildImagesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).productImages,
          style: AppTextStyles.titleLarge(context),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 110,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              ..._existingImages.asMap().entries.map(
                    (entry) => _buildImageTile(
                      url: entry.value,
                      onRemove: () {
                        setState(() {
                          _existingImages.removeAt(entry.key);
                        });
                      },
                    ),
                  ),
              ..._newImages.asMap().entries.map(
                    (entry) => _buildImageTile(
                      file: entry.value,
                      onRemove: () {
                        setState(() {
                          _newImages.removeAt(entry.key);
                        });
                      },
                    ),
                  ),
              if (_existingImages.length + _newImages.length < 5)
                _buildAddImageButton(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImageTile({String? url, File? file, VoidCallback? onRemove}) {
    return Stack(
      children: [
        Container(
          width: 100,
          height: 100,
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.grey.shade200,
          ),
          clipBehavior: Clip.antiAlias,
          child: file != null
              ? Image.file(file, fit: BoxFit.cover)
              : url != null
                  ? Image.network(url, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Icon(Icons.image, color: Colors.grey.shade400))
                  : Icon(Icons.image, color: Colors.grey.shade400),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: AppColors.error,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 14, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddImageButton() {
    return GestureDetector(
      onTap: _showImageSourceDialog,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
            width: 2,
          ),
          color: AppColors.primary.withOpacity(0.04),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_a_photo_outlined,
                color: AppColors.primary.withOpacity(0.6)),
            const SizedBox(height: 4),
            Text(
              AppLocalizations.of(context).addImage,
              style: AppTextStyles.labelSmall(context).copyWith(
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(AppLocalizations.of(context).takePhoto),
              onTap: () async {
                Navigator.pop(context);
                final picker = ImagePicker();
                final picked =
                    await picker.pickImage(source: ImageSource.camera);
                if (picked != null) {
                  setState(() => _newImages.add(File(picked.path)));
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(AppLocalizations.of(context).chooseFromGallery),
              onTap: () async {
                Navigator.pop(context);
                final picker = ImagePicker();
                final picked =
                    await picker.pickImage(source: ImageSource.gallery);
                if (picked != null) {
                  setState(() => _newImages.add(File(picked.path)));
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          label: AppLocalizations.of(context).productName,
          controller: _nameController,
          validator: (v) =>
              v == null || v.isEmpty ? AppLocalizations.of(context).requiredField : null,
        ),
        const SizedBox(height: 14),
        CustomTextField(
          label: AppLocalizations.of(context).brand,
          controller: _brandController,
          validator: (v) =>
              v == null || v.isEmpty ? AppLocalizations.of(context).requiredField : null,
        ),
        const SizedBox(height: 14),
        CustomTextField(
          label: AppLocalizations.of(context).productDescription,
          controller: _descriptionController,
          maxLines: 4,
          validator: (v) =>
              v == null || v.isEmpty ? AppLocalizations.of(context).requiredField : null,
        ),
      ],
    );
  }

  Widget _buildPricingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          label: AppLocalizations.of(context).price,
          controller: _priceController,
          keyboardType: TextInputType.number,
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 12, right: 4),
            child: Text('PKR',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          ),
          validator: (v) {
            if (v == null || v.isEmpty) return AppLocalizations.of(context).requiredField;
            if (double.tryParse(v) == null) return AppLocalizations.of(context).invalidValue;
            return null;
          },
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                label: AppLocalizations.of(context).stockQuantity,
                controller: _stockController,
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return AppLocalizations.of(context).requiredField;
                  if (int.tryParse(v) == null) return AppLocalizations.of(context).invalidValue;
                  return null;
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CustomTextField(
                label: AppLocalizations.of(context).skuCode,
                controller: _skuController,
                validator: (v) =>
                    v == null || v.isEmpty ? AppLocalizations.of(context).requiredField : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        CustomTextField(
          label: AppLocalizations.of(context).lowStockThreshold,
          controller: _lowStockThresholdController,
          keyboardType: TextInputType.number,
          initialValue: '5',
        ),
      ],
    );
  }

  Widget _buildCategorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomDropdown<String>(
          label: AppLocalizations.of(context).category,
          value: _selectedCategory,
          hint: AppLocalizations.of(context).category,
          items: const [
            DropdownMenuItem(value: 'Sunglasses', child: Text('Sunglasses')),
            DropdownMenuItem(value: 'Eyeglasses', child: Text('Eyeglasses')),
            DropdownMenuItem(value: 'Lenses', child: Text('Lenses')),
            DropdownMenuItem(value: 'Accessories', child: Text('Accessories')),
          ],
          onChanged: (v) => setState(() => _selectedCategory = v),
          validator: (v) =>
              v == null ? AppLocalizations.of(context).requiredField : null,
        ),
        const SizedBox(height: 14),
        CustomDropdown<String>(
          label: AppLocalizations.of(context).frameShape,
          value: _selectedFrameShape,
          hint: AppLocalizations.of(context).frameShape,
          items: const [
            DropdownMenuItem(value: 'Round', child: Text('Round')),
            DropdownMenuItem(value: 'Square', child: Text('Square')),
            DropdownMenuItem(value: 'Aviator', child: Text('Aviator')),
            DropdownMenuItem(value: 'Wayfarer', child: Text('Wayfarer')),
            DropdownMenuItem(value: 'Cat Eye', child: Text('Cat Eye')),
            DropdownMenuItem(value: 'Oval', child: Text('Oval')),
          ],
          onChanged: (v) => setState(() => _selectedFrameShape = v),
        ),
        const SizedBox(height: 14),
        CustomDropdown<String>(
          label: AppLocalizations.of(context).gender,
          value: _selectedGender,
          hint: AppLocalizations.of(context).gender,
          items: const [
            DropdownMenuItem(value: 'Men', child: Text('Men')),
            DropdownMenuItem(value: 'Women', child: Text('Women')),
            DropdownMenuItem(value: 'Unisex', child: Text('Unisex')),
          ],
          onChanged: (v) => setState(() => _selectedGender = v),
        ),
      ],
    );
  }

  Widget _buildLensOptionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppLocalizations.of(context).lensOptions,
              style: AppTextStyles.titleLarge(context),
            ),
            TextButton.icon(
              onPressed: _addLensOption,
              icon: const Icon(Icons.add, size: 18),
              label: Text(AppLocalizations.of(context).addLensOption),
            ),
          ],
        ),
        if (_lensOptions.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'No lens options added',
              style: AppTextStyles.bodyMedium(context).copyWith(
                color: Colors.grey,
              ),
            ),
          ),
        ..._lensOptions.asMap().entries.map(
              (entry) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(entry.value.name),
                  subtitle: Text(
                      'PKR ${entry.value.priceModifier.toStringAsFixed(0)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline,
                        color: AppColors.error, size: 20),
                    onPressed: () {
                      setState(() {
                        _lensOptions.removeAt(entry.key);
                      });
                    },
                  ),
                ),
              ),
            ),
      ],
    );
  }

  void _addLensOption() {
    final nameController = TextEditingController();
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).addLensOption),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(
              label: 'Lens Name',
              controller: nameController,
            ),
            const SizedBox(height: 12),
            CustomTextField(
              label: 'Price Modifier (PKR)',
              controller: priceController,
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  priceController.text.isNotEmpty) {
                setState(() {
                  _lensOptions.add(LensOption(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: nameController.text,
                    priceModifier:
                        double.tryParse(priceController.text) ?? 0,
                  ));
                });
                Navigator.pop(context);
              }
            },
            child: Text(AppLocalizations.of(context).save),
          ),
        ],
      ),
    );
  }

  Widget _buildTryOnSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).tryOn,
          style: AppTextStyles.titleLarge(context),
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: 'Frame Asset URL (for AR Try-On)',
          controller: _frameAssetController,
          hint: 'https://example.com/frame.glb',
        ),
      ],
    );
  }

  Widget _buildPublishSection() {
    return SwitchListTile(
      title: Text(
        _isPublished ? AppLocalizations.of(context).published : AppLocalizations.of(context).draft,
        style: AppTextStyles.titleMedium(context),
      ),
      subtitle: Text(
        _isPublished ? AppLocalizations.of(context).published : AppLocalizations.of(context).draft,
        style: AppTextStyles.bodySmall(context).copyWith(
          color: Colors.grey.shade500,
        ),
      ),
      value: _isPublished,
      onChanged: (v) => setState(() => _isPublished = v),
      activeColor: AppColors.primary,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: _isSaving ? null : _saveProduct,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: _isSaving
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                AppLocalizations.of(context).save,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
      ),
    );
  }

  Widget _buildDeleteButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: _confirmDeleteProduct,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.error,
          side: const BorderSide(color: AppColors.error),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          AppLocalizations.of(context).deleteProduct,
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final product = ProductModel(
        id: widget.productId ?? '',
        name: _nameController.text.trim(),
        brand: _brandController.text.trim(),
        description: _descriptionController.text.trim(),
        category: _selectedCategory ?? '',
        basePrice: double.tryParse(_priceController.text) ?? 0,
        images: _existingImages,
        lensOptions: _lensOptions,
        stock: Stock(
          quantity: int.tryParse(_stockController.text) ?? 0,
          sku: _skuController.text.trim(),
          lowStockThreshold:
              int.tryParse(_lowStockThresholdController.text) ?? 5,
        ),
        isPublished: _isPublished,
        frameShape: _selectedFrameShape,
        gender: _selectedGender,
        frameAssetForTryOn: _frameAssetController.text.trim().isEmpty
            ? null
            : _frameAssetController.text.trim(),
      );

      if (_isEditMode) {
        await ref.read(updateProductProvider(product).future);
      } else {
        await ref.read(addProductProvider(product).future);
      }

      ref.invalidate(inventoryListProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).productSaved),
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Something went wrong'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _confirmDeleteProduct() {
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
              if (widget.productId != null) {
                await ref
                    .read(deleteProductProvider(widget.productId!).future);
                ref.invalidate(inventoryListProvider);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        AppLocalizations.of(context).productDeleted,
                      ),
                    ),
                  );
                  context.pop();
                }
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
