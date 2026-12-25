import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/core/product_category.dart';
import './product_form_controller.dart';
import './product_form_error.dart';

class EditProductController extends ProductFormController {
  EditProductController(
    this.docId, {
    this.bundleMode = false,
    super.firestore,
    super.storage,
    super.imagePicker,
  });

  final String docId;
  final bool bundleMode;
  final isDraft = false.obs;
  final isProductLoaded = false.obs;
  final loadError = RxnString();

  @override
  bool get isBundleForm => bundleMode;

  @override
  void onInit() {
    super.onInit();
    isBundle.value = bundleMode;
    _initData();
  }

  Future<void> retryLoad() => _initData();

  Future<void> _initData() async {
    if (isLoading.value) return;
    isLoading.value = true;
    loadError.value = null;
    try {
      await fetchDropdownData();
      await _fetchProductData();
    } catch (error) {
      loadError.value = productFormErrorMessage(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _fetchProductData() async {
    final snapshot = await db.collection('products').doc(docId).get();
    final data = snapshot.data();
    if (!snapshot.exists || data == null) {
      loadError.value = 'This product no longer exists.';
      return;
    }

    titleCtrl.text = _stringValue(data['title']);
    descCtrl.text = _stringValue(data['description']);
    usesCtrl.text = _stringValue(data['how_to_use']);
    ingredientsCtrl.text = _stringValue(data['ingredients']);
    final category = _stringValue(
      data['category'],
      fallback: ProductFormController.categoryPlaceholder,
    );
    selectedCategory.value = ProductCategory.isSelectable(category)
        ? category
        : ProductFormController.categoryPlaceholder;
    selectedAvailability.value = _stringValue(
      data['availability'],
      fallback: ProductFormController.availabilityPlaceholder,
    );
    isBundle.value = data['isBundle'] is bool
        ? data['isBundle'] as bool
        : bundleMode;
    isFeatured.value = data['isFeatured'] == true;
    isDraft.value = data['isDraft'] == true;
    retainDropdownValues(
      category: selectedCategory.value,
      availability: selectedAvailability.value,
    );

    final sizes = _stringList(data['size']);
    final images = _stringList(data['images']);
    final prices = _listValue(data['price']);
    final oldPrices = _listValue(data['oldPrice']);
    final quantities = _listValue(data['qty']);
    final additionalImages = _stringList(data['additionalImages']);
    final variantCount = sizes.isEmpty ? 1 : sizes.length;

    productSizes.assignAll(
      sizes.isEmpty
          ? [ProductFormController.sizePlaceholder]
          : sizes.map(
              (size) =>
                  size.isEmpty ? ProductFormController.sizePlaceholder : size,
            ),
    );
    variantImageUrls.assignAll([
      for (var index = 0; index < variantCount; index++)
        index < images.length ? images[index] : '',
    ]);
    variantImageBytes.assignAll(List<Uint8List?>.filled(variantCount, null));

    priceCtrls.assignAll([
      for (var index = 0; index < variantCount; index++)
        TextEditingController(text: _listString(prices, index)),
    ]);
    oldPriceCtrls.assignAll([
      for (var index = 0; index < variantCount; index++)
        TextEditingController(text: _listString(oldPrices, index)),
    ]);
    qtyCtrls.assignAll([
      for (var index = 0; index < variantCount; index++)
        TextEditingController(text: _listString(quantities, index)),
    ]);
    isOldPriceEnabled.assignAll([
      for (var index = 0; index < variantCount; index++)
        _listString(oldPrices, index).isNotEmpty &&
            _listString(oldPrices, index) != '0',
    ]);

    additionalImageUrls.assignAll(additionalImages);
    additionalImageBytes.assignAll(
      List<Uint8List?>.filled(additionalImages.length, null),
    );
    for (final size in sizes) {
      if (size.isNotEmpty && !availableSizes.contains(size)) {
        availableSizes.add(size);
      }
    }
    isProductLoaded.value = true;
    onFormChanged();
  }

  String _stringValue(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? fallback : text;
  }

  List<String> _stringList(Object? value) {
    if (value is! List) return const [];
    return value
        .map((entry) => entry?.toString().trim() ?? '')
        .toList(growable: false);
  }

  List<Object?> _listValue(Object? value) => value is List ? value : const [];

  String _listString(List<Object?> values, int index) =>
      index < values.length ? _stringValue(values[index]) : '';

  Future<void> updateProduct({bool publish = false}) async {
    if (isLoading.value || !isProductLoaded.value) return;
    final willBePublished = publish || !isDraft.value;
    if (willBePublished && !isPublishReady) {
      Get.snackbar(
        'Complete required fields',
        missingFields.join(', '),
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;
    try {
      final variantUrls = await uploadVariantImages();
      final additionalUrls = await uploadAdditionalImages();
      final saveAsDraft = !willBePublished;
      final data =
          buildProductData(
            variantUrls: variantUrls,
            additionalUrls: additionalUrls,
          )..addAll({
            'isDraft': saveAsDraft,
            'updatedAt': FieldValue.serverTimestamp(),
          });

      await db.collection('products').doc(docId).update(data);
      isDraft.value = saveAsDraft;
      closeForm();
      Get.snackbar(
        'Success',
        publish
            ? 'Product published.'
            : saveAsDraft
            ? 'Draft saved.'
            : 'Product updated.',
      );
    } catch (error) {
      Get.snackbar(
        'Could not update product',
        productFormErrorMessage(error),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
