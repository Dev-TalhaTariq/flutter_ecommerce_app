class ProductCategory {
  ProductCategory._();

  static bool isSelectable(String value) {
    final normalized = value.trim().toLowerCase();
    return normalized.isNotEmpty && normalized != 'featured';
  }
}
