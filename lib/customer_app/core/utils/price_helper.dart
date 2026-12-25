import '../../features/product/models/product_model.dart';

class PriceHelper {
  PriceHelper._();

  static int? currentPrice(ProductModel p) =>
      p.price.isNotEmpty ? p.price.first : null;

  static int? validOldPrice(ProductModel p) {
    final list = p.oldPrice;
    if (list == null || list.isEmpty) return null;

    final old = list.first;
    final current = currentPrice(p);
    if (old == null || old <= 0) return null;
    if (current != null && old <= current) return null;
    return old;
  }

  static String? discountLabel(ProductModel p) {
    final percent = _calculatedDiscount(p) ?? _storedDiscount(p);
    return percent == null ? null : '$percent% OFF';
  }

  static String currentRs(ProductModel p) {
    final current = currentPrice(p);
    return current == null ? 'N/A' : 'Rs $current';
  }

  static String? oldRs(ProductModel p) {
    final old = validOldPrice(p);
    return old == null ? null : 'Rs $old';
  }

  static int? _calculatedDiscount(ProductModel p) {
    final current = currentPrice(p);
    final old = validOldPrice(p);
    if (current == null || old == null) return null;
    return _validPercent(((old - current) / old * 100).round());
  }

  static int? _storedDiscount(ProductModel p) {
    final text = p.discount?.replaceAll('%', '').trim() ?? '';
    final value = num.tryParse(text);
    if (value == null || !value.isFinite) return null;
    return _validPercent(value.round());
  }

  static int? _validPercent(int value) =>
      value > 0 && value < 100 ? value : null;
}