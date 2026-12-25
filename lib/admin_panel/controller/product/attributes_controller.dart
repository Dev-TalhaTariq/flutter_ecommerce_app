import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../shared/core/firebase/app_firebase.dart';
import '../../../shared/core/product_category.dart';

class AttributeController extends GetxController {
  final categoryCtrl = TextEditingController();
  final sizeCtrl = TextEditingController();
  final availabilityCtrl = TextEditingController();

  final selectedImageBytes = Rx<Uint8List?>(null);
  final editImageBytes = Rx<Uint8List?>(null);
  final isLoading = false.obs;

  FirebaseFirestore get _db => AppFirebase.db;

  Future<void> pickImage() => _pickInto(selectedImageBytes);

  Future<void> pickEditImage() => _pickInto(editImageBytes);

  Future<void> addCategory() async {
    final name = categoryCtrl.text.trim();
    final image = selectedImageBytes.value;
    if (name.isEmpty || image == null) {
      Get.snackbar('Required', 'Please provide icon and name');
      return;
    }
    if (!ProductCategory.isSelectable(name)) {
      Get.snackbar(
        'Invalid category',
        'Featured is a product setting, not a category.',
      );
      return;
    }
    await _run(() async {
      if (await _exists('categories', 'name', name)) return false;
      await _db.collection('categories').add({
        'name': name,
        'image': await _upload(image),
        'createdAt': FieldValue.serverTimestamp(),
      });
      categoryCtrl.clear();
      selectedImageBytes.value = null;
      return true;
    });
  }

  Future<void> addSimpleAttribute(
    String collection,
    String field,
    TextEditingController input,
  ) async {
    final value = input.text.trim();
    if (value.isEmpty) return;
    await _run(() async {
      if (await _exists(collection, field, value)) return false;
      await _db.collection(collection).add({
        field: value,
        'createdAt': FieldValue.serverTimestamp(),
      });
      input.clear();
      return true;
    });
  }

  Future<bool> updateAttribute(
    String docId,
    String collection,
    String field,
    String value,
  ) {
    return _run(() async {
      if (await _exists(collection, field, value, except: docId)) return false;
      await _db.collection(collection).doc(docId).update({field: value});
      return true;
    });
  }

  Future<bool> updateCategory(
    String docId,
    String oldName,
    String newName,
    String oldImageUrl,
  ) {
    if (!ProductCategory.isSelectable(newName)) {
      Get.snackbar(
        'Invalid category',
        'Featured is a product setting, not a category.',
      );
      return Future.value(false);
    }
    return _run(() async {
      if (await _exists('categories', 'name', newName, except: docId)) {
        return false;
      }
      final image = editImageBytes.value;
      final batch = _db.batch();
      batch.update(_db.collection('categories').doc(docId), {
        'name': newName,
        'image': image == null ? oldImageUrl : await _upload(image),
      });
      if (newName != oldName) {
        final products = await _db
            .collection('products')
            .where('category', isEqualTo: oldName)
            .get();
        for (final doc in products.docs) {
          batch.update(doc.reference, {'category': newName});
        }
      }
      await batch.commit();
      editImageBytes.value = null;
      return true;
    });
  }

  Future<bool> _run(Future<bool> Function() task) async {
    if (isLoading.value) return false;
    isLoading.value = true;
    try {
      return await task();
    } catch (e) {
      debugPrint('Attribute save failed: $e');
      Get.snackbar('Error', 'Could not save. Please try again.');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> _exists(
    String collection,
    String field,
    String value, {
    String? except,
  }) async {
    final found = await _db
        .collection(collection)
        .where(field, isEqualTo: value)
        .get();
    final exists = found.docs.any((d) => d.id != except);
    if (exists) Get.snackbar('Duplicate', '$value already exists!');
    return exists;
  }

  Future<String> _upload(Uint8List bytes) async {
    final ref = FirebaseStorage.instance.ref(
      'category_icons/cat_${DateTime.now().millisecondsSinceEpoch}',
    );
    await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
    return ref.getDownloadURL();
  }

  Future<void> _pickInto(Rx<Uint8List?> target) async {
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (file != null) target.value = await file.readAsBytes();
    } catch (_) {
      Get.snackbar('Image error', 'Could not open that image.');
    }
  }

  @override
  void onClose() {
    categoryCtrl.dispose();
    sizeCtrl.dispose();
    availabilityCtrl.dispose();
    super.onClose();
  }
}
