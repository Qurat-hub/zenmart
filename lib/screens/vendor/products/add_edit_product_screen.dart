import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../../models/category_model.dart';
import '../../../models/product_model.dart';
import '../../../services/category_service.dart';
import '../../../services/image_upload_service.dart';
import '../../../services/product_service.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/image_picker_field.dart';
import '../../../widgets/primary_button.dart';
import '../categories/manage_categories_screen.dart';

/// Add-or-edit form for a single product. Pass [product] to edit an
/// existing one, or leave it null to create a new product for [shopId].
class AddEditProductScreen extends StatefulWidget {
  final String shopId;
  final ProductModel? product;

  const AddEditProductScreen({
    super.key,
    required this.shopId,
    this.product,
  });

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final ProductService _productService = ProductService();
  final CategoryService _categoryService = CategoryService();
  final ImageUploadService _imageService = ImageUploadService.instance;

  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _priceController;
  late final TextEditingController _discountController;
  late final TextEditingController _stockController;
  late final TextEditingController _skuController;

  String? _categoryId;
  bool _isAvailable = true;
  File? _pickedImage;
  String _existingImageUrl = '';
  bool _isSaving = false;
  bool _isUploadingImage = false;

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _nameController = TextEditingController(text: p?.name ?? '');
    _descriptionController = TextEditingController(text: p?.description ?? '');
    _priceController =
        TextEditingController(text: p != null ? p.price.toStringAsFixed(0) : '');
    _discountController = TextEditingController(
        text: p != null && p.discountPrice > 0
            ? p.discountPrice.toStringAsFixed(0)
            : '');
    _stockController =
        TextEditingController(text: p != null ? p.stock.toString() : '');
    _skuController = TextEditingController(text: p?.sku ?? '');
    _categoryId = p?.categoryId;
    _isAvailable = p?.isAvailable ?? true;
    _existingImageUrl = p?.imageUrl ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _discountController.dispose();
    _stockController.dispose();
    _skuController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final file = await _imageService.pickImage();
    if (file == null) return;
    setState(() {
      _pickedImage = file;
      _existingImageUrl = '';
    });
  }

  void _removeImage() {
    setState(() {
      _pickedImage = null;
      _existingImageUrl = '';
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    if (_categoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose a category')),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final name = _nameController.text.trim();

      final duplicate = await _productService.productNameExists(
        widget.shopId,
        name,
        excludeId: widget.product?.id,
      );
      if (duplicate) {
        throw Exception('A product with this name already exists in your shop.');
      }

      String imageUrl = _existingImageUrl;
      if (_pickedImage != null) {
        setState(() => _isUploadingImage = true);
        imageUrl =await _imageService.uploadImage(
          file: _pickedImage!,
          folder: 'products/${widget.shopId}',
        );
        setState(() => _isUploadingImage = false);
      }

      final price = double.parse(_priceController.text.trim());
      final discount = _discountController.text.trim().isEmpty
          ? 0.0
          : double.parse(_discountController.text.trim());
      final stock = int.parse(_stockController.text.trim());

      if (_isEditing) {
        final updated = widget.product!.copyWith(
          categoryId: _categoryId,
          name: name,
          description: _descriptionController.text.trim(),
          price: price,
          discountPrice: discount,
          stock: stock,
          sku: _skuController.text.trim(),
          imageUrl: imageUrl,
          galleryImages: imageUrl.isEmpty
              ? widget.product!.galleryImages
              : [imageUrl],
          isAvailable: _isAvailable,
        );
        await _productService.updateProduct(updated);
      } else {
        final now = Timestamp.now();
        final newProduct = ProductModel(
          id: '',
          shopId: widget.shopId,
          categoryId: _categoryId!,
          name: name,
          description: _descriptionController.text.trim(),
          price: price,
          discountPrice: discount,
          stock: stock,
          sku: _skuController.text.trim(),
          imageUrl: imageUrl,
          galleryImages: imageUrl.isEmpty ? [] : [imageUrl],
          isAvailable: _isAvailable,
          createdAt: now,
          updatedAt: now,
        );
        await _productService.addProduct(newProduct);
      }

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_isEditing ? 'Product updated' : 'Product added')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
          _isUploadingImage = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Product' : 'Add Product'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: ImagePickerField(
                existingImageUrl: _existingImageUrl,
                pickedFile: _pickedImage,
                isUploading: _isUploadingImage,
                onTap: _pickImage,
                onRemove: (_pickedImage != null || _existingImageUrl.isNotEmpty)
                    ? _removeImage
                    : null,
                size: 140,
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: _nameController,
              label: 'Product name',
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Product name is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            CustomTextField(
              controller: _descriptionController,
              label: 'Description',
              keyboardType: TextInputType.multiline,
              maxLines: 3,
            ),
            const SizedBox(height: 14),
            _buildCategoryDropdown(),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _priceController,
                    label: 'Price',
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    validator: (value) {
                      final parsed = double.tryParse((value ?? '').trim());
                      if (parsed == null || parsed <= 0) {
                        return 'Enter a valid price';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomTextField(
                    controller: _discountController,
                    label: 'Discount price (optional)',
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return null;
                      final parsed = double.tryParse(value.trim());
                      final price = double.tryParse(_priceController.text.trim());
                      if (parsed == null || parsed < 0) {
                        return 'Invalid amount';
                      }
                      if (price != null && parsed >= price) {
                        return 'Must be less than price';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _stockController,
                    label: 'Stock quantity',
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      final parsed = int.tryParse((value ?? '').trim());
                      if (parsed == null || parsed < 0) {
                        return 'Enter a valid stock count';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomTextField(
                    controller: _skuController,
                    label: 'SKU (optional)',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Available for sale'),
              value: _isAvailable,
              onChanged: (value) => setState(() => _isAvailable = value),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: _isEditing ? 'Save Changes' : 'Add Product',
              isLoading: _isSaving,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return StreamBuilder<List<CategoryModel>>(
      stream: _categoryService.getShopCategories(widget.shopId),
      builder: (context, snapshot) {
        final categories = snapshot.data ?? [];

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LinearProgressIndicator();
        }

        if (categories.isEmpty) {
          return OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    ManageCategoriesScreen(shopId: widget.shopId),
              ),
            ),
            icon: const Icon(Icons.add),
            label: const Text('Create a category first'),
          );
        }

        // Keep the selection valid if the previously chosen category
        // was deleted or belongs to a different shop.
        if (_categoryId != null &&
            !categories.any((c) => c.id == _categoryId)) {
          _categoryId = null;
        }

        return DropdownButtonFormField<String>(
          value: _categoryId,
          decoration: const InputDecoration(labelText: 'Category'),
          items: categories
              .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
              .toList(),
          onChanged: (value) => setState(() => _categoryId = value),
          validator: (value) =>
              value == null ? 'Please choose a category' : null,
        );
      },
    );
  }
}
