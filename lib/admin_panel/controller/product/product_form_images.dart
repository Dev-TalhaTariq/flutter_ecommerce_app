part of 'product_form_controller.dart';

extension ProductImages on ProductFormController {
  Future<void> pickVariantImage(int index) async {
    if (index < 0 || index >= variantImageBytes.length) return;
    final bytes = await _pick(70);
    if (bytes == null) return;
    variantImageBytes[index] = bytes;
    onFormChanged();
  }

  Future<void> pickAdditionalImage() async {
    final bytes = await _pick(60);
    if (bytes == null) return;
    additionalImageUrls.add('');
    additionalImageBytes.add(bytes);
  }

  Future<void> replaceAdditionalImage(int index) async {
    if (index < 0 || index >= additionalImageBytes.length) return;
    final bytes = await _pick(70);
    if (bytes == null) return;
    additionalImageBytes[index] = bytes;
  }

  void removeAdditionalImage(int index) {
    if (index < 0 || index >= additionalImageUrls.length) return;
    additionalImageUrls.removeAt(index);
    additionalImageBytes.removeAt(index);
  }

  Future<Uint8List?> _pick(int quality) async {
    try {
      final file = await imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: quality,
      );
      return file == null ? null : await file.readAsBytes();
    } on PlatformException catch (error) {
      Get.snackbar(
        'Image error',
        productFormErrorMessage(error),
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    } catch (error) {
      Get.snackbar(
        'Image error',
        productFormErrorMessage(error),
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    }
  }

  Future<String> _uploadBytes(Uint8List bytes, String folder) async {
    final name = '${DateTime.now().microsecondsSinceEpoch}.jpg';
    final reference = storageClient.ref().child('products/$folder/$name');
    await reference.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
    return reference.getDownloadURL();
  }

  Future<List<String>> uploadVariantImages() async {
    final urls = <String>[];
    for (var index = 0; index < productSizes.length; index++) {
      final bytes = variantImageBytes[index];
      urls.add(
        bytes == null
            ? variantImageUrls[index]
            : await _uploadBytes(bytes, 'variants'),
      );
    }
    return urls;
  }

  Future<List<String>> uploadAdditionalImages() async {
    final urls = <String>[];
    for (var index = 0; index < additionalImageUrls.length; index++) {
      final bytes = additionalImageBytes[index];
      urls.add(
        bytes == null
            ? additionalImageUrls[index]
            : await _uploadBytes(bytes, 'marketing'),
      );
    }
    return urls;
  }
}
