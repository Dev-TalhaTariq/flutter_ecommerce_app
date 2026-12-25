part of 'product_form_controller.dart';

extension ProductData on ProductFormController {
  bool get isPublishReady => missingFields.isEmpty;

  List<String> get missingFields {
    final missing = <String>[];
    if (titleCtrl.text.trim().isEmpty) missing.add('Title');
    if (descCtrl.text.trim().isEmpty) missing.add('Description');
    if (selectedCategory.value == ProductFormController.categoryPlaceholder ||
        !categoriesList.contains(selectedCategory.value)) {
      missing.add('Category');
    }
    if (selectedAvailability.value == ProductFormController.availabilityPlaceholder ||
        !availabilityList.contains(selectedAvailability.value)) {
      missing.add('Availability');
    }
    if (productSizes.isEmpty) {
      missing.add('At least one variant');
      return missing;
    }

    for (var index = 0; index < productSizes.length; index++) {
      final variant = index + 1;
      if (productSizes[index] == ProductFormController.sizePlaceholder ||
          !availableSizes.contains(productSizes[index])) {
        missing.add('Variant $variant size');
      }
      if (variantImageBytes[index] == null &&
          variantImageUrls[index].trim().isEmpty) {
        missing.add('Variant $variant image');
      }
      final price = int.tryParse(priceCtrls[index].text.trim());
      if (price == null || price <= 0) {
        missing.add('Variant $variant price');
      }
      final qty = int.tryParse(qtyCtrls[index].text.trim());
      if (qty == null || qty < 0) missing.add('Variant $variant quantity');
      if (isOldPriceEnabled[index]) {
        final oldPrice = int.tryParse(oldPriceCtrls[index].text.trim());
        if (oldPrice == null || price == null || oldPrice <= price) {
          missing.add('Variant $variant old price');
        }
      }
    }
    return missing;
  }

  Map<String, dynamic> buildProductData({
    required List<String> variantUrls,
    required List<String> additionalUrls,
  }) {
    final oldPrices = <int?>[
      for (var index = 0; index < oldPriceCtrls.length; index++)
        isOldPriceEnabled[index]
            ? int.tryParse(oldPriceCtrls[index].text.trim())
            : null,
    ];

    return {
      'title': titleCtrl.text.trim(),
      'description': descCtrl.text.trim(),
      'how_to_use': usesCtrl.text.trim(),
      'ingredients': ingredientsCtrl.text.trim(),
      'category': _real(
        selectedCategory.value,
        ProductFormController.categoryPlaceholder,
      ),
      'availability': _real(
        selectedAvailability.value,
        ProductFormController.availabilityPlaceholder,
      ),
      'isBundle': isBundle.value,
      'isFeatured': isFeatured.value,
      'size': [
        for (final s in productSizes)
          _real(s, ProductFormController.sizePlaceholder),
      ],
      'images': variantUrls,
      'additionalImages': additionalUrls,
      'price': priceCtrls
          .map((controller) => int.tryParse(controller.text.trim()) ?? 0)
          .toList(),
      'qty': qtyCtrls
          .map((controller) => int.tryParse(controller.text.trim()) ?? 0)
          .toList(),
      'oldPrice': oldPrices,
    };
  }

  String _real(String value, String placeholder) =>
      value == placeholder ? '' : value;
}
