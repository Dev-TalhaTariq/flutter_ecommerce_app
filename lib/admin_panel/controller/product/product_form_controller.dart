import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../shared/core/firebase/app_firebase.dart';
import '../../../shared/core/product_category.dart';
import './product_form_error.dart';
part './product_form_data.dart';
part './product_form_images.dart';
part './product_form_variants.dart';

abstract class ProductFormController extends GetxController {
  ProductFormController({
    this.firestore,
    this.storage,
    ImagePicker? imagePicker,
  }) : imagePicker = imagePicker ?? ImagePicker();

  static const categoryPlaceholder = 'Select Category';
  static const sizePlaceholder = 'Select Size';
  static const availabilityPlaceholder = 'Select Status';

  final FirebaseFirestore? firestore;
  final FirebaseStorage? storage;
  final ImagePicker imagePicker;

  FirebaseFirestore get db => firestore ?? AppFirebase.db;
  FirebaseStorage get storageClient => storage ?? FirebaseStorage.instance;

  bool get isBundleForm => false;

  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final usesCtrl = TextEditingController();
  final ingredientsCtrl = TextEditingController();

  final isLoading = false.obs;
  final isBundle = false.obs;
  final isFeatured = false.obs;
  final formTick = 0.obs;
  final dropdownError = RxnString();

  final categoriesList = <String>[categoryPlaceholder].obs;
  final availableSizes = <String>[sizePlaceholder].obs;
  final availabilityList = <String>[availabilityPlaceholder].obs;
  final selectedCategory = categoryPlaceholder.obs;
  final selectedAvailability = availabilityPlaceholder.obs;

  final productSizes = <String>[].obs;
  final priceCtrls = <TextEditingController>[].obs;
  final oldPriceCtrls = <TextEditingController>[].obs;
  final qtyCtrls = <TextEditingController>[].obs;
  final isOldPriceEnabled = <bool>[].obs;
  final variantImageUrls = <String>[].obs;
  final variantImageBytes = <Uint8List?>[].obs;
  final additionalImageUrls = <String>[].obs;
  final additionalImageBytes = <Uint8List?>[].obs;

  void onFormChanged() => formTick.value++;

  Future<void> fetchDropdownData() async {
    dropdownError.value = null;
    try {
      final results = await Future.wait<QuerySnapshot<Map<String, dynamic>>>([
        db.collection('categories').get(),
        db.collection('sizes').get(),
        db.collection('availability').get(),
      ]);

      categoriesList.assignAll([
        categoryPlaceholder,
        ..._optionValues(
          results[0],
          'name',
        ).where(ProductCategory.isSelectable),
      ]);
      availableSizes.assignAll([
        sizePlaceholder,
        ..._optionValues(results[1], 'value'),
      ]);
      availabilityList.assignAll([
        availabilityPlaceholder,
        ..._optionValues(results[2], 'status'),
      ]);
      retainDropdownValues(
        category: selectedCategory.value,
        availability: selectedAvailability.value,
      );
      for (final size in productSizes) {
        _retainValue(availableSizes, size);
      }
    } on FirebaseException catch (error) {
      dropdownError.value = productFormErrorMessage(error);
      rethrow;
    } catch (error) {
      dropdownError.value = productFormErrorMessage(error);
      rethrow;
    }
  }

  List<String> _optionValues(
    QuerySnapshot<Map<String, dynamic>> snapshot,
    String field,
  ) {
    return snapshot.docs
        .map((document) => document.data()[field]?.toString().trim() ?? '')
        .where((value) => value.isNotEmpty)
        .toSet()
        .toList();
  }

  Future<void> retryDropdownData() async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      await fetchDropdownData();
    } catch (_) {
      return;
    } finally {
      isLoading.value = false;
    }
  }

  void retainDropdownValues({
    required String category,
    required String availability,
  }) {
    if (ProductCategory.isSelectable(category)) {
      _retainValue(categoriesList, category);
    }
    _retainValue(availabilityList, availability);
  }

  void _retainValue(RxList<String> options, String value) {
    if (value.isNotEmpty && !options.contains(value)) options.add(value);
  }

  void closeForm() {
    if (!isClosed) Get.key.currentState?.pop();
  }

  @override
  void onClose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    usesCtrl.dispose();
    ingredientsCtrl.dispose();
    for (final controller in priceCtrls) {
      controller.dispose();
    }
    for (final controller in oldPriceCtrls) {
      controller.dispose();
    }
    for (final controller in qtyCtrls) {
      controller.dispose();
    }
    super.onClose();
  }
}
