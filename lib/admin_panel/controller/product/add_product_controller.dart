import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../core/theme/admin_colors.dart';
import './product_form_controller.dart';
import './product_form_error.dart';

class AddProductController extends ProductFormController {
  AddProductController({
    this.bundleMode = false,
    super.firestore,
    super.storage,
    super.imagePicker,
  });

  final bool bundleMode;

  @override
  bool get isBundleForm => bundleMode;

  @override
  void onInit() {
    super.onInit();
    isBundle.value = bundleMode;
    addNewSize();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    isLoading.value = true;
    try {
      await fetchDropdownData();
    } catch (error) {
      Get.snackbar(
        'Could not load product options',
        productFormErrorMessage(error),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveProduct({required bool isDraft}) async {
    if (isLoading.value) return;
    if (!isDraft && !isPublishReady) {
      Get.snackbar(
        'Complete required fields',
        missingFields.join(', '),
        backgroundColor: AdminColors.warning,
        colorText: AdminColors.textOnAccent,
      );
      return;
    }

    if (isDraft && titleCtrl.text.trim().isEmpty) {
      Get.snackbar('Title required', 'Add a title before saving a draft.');
      return;
    }

    isLoading.value = true;
    try {
      final variantUrls = await uploadVariantImages();
      final additionalUrls = await uploadAdditionalImages();
      final data =
      buildProductData(
        variantUrls: variantUrls,
        additionalUrls: additionalUrls,
      )..addAll({
        'isDraft': isDraft,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      await db.collection('products').add(data);
      closeForm();
      Get.snackbar(
        'Success',
        isDraft ? 'Saved as draft.' : 'Product published.',
        backgroundColor: AdminColors.success,
        colorText: AdminColors.textOnAccent,
      );
    } catch (error) {
      Get.snackbar(
        'Could not save product',
        productFormErrorMessage(error),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
