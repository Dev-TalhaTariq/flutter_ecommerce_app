class CartItemModel {
  final String productId;
  final String title;
  final String image;
  final String size;
  final int price;
  final String? discount;
  int quantity;
  bool isBundle;
  CartItemModel({
    required this.productId,
    required this.title,
    required this.image,
    required this.size,
    required this.price,
    this.quantity = 1,
    this.isBundle = false,
    this.discount,
  });

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'title': title,
    'image': image,
    'size': size,
    'price': price,
    'quantity': quantity,
    'isBundle': isBundle,
    'discount': discount,
  };

  factory CartItemModel.fromJson(Map<String, dynamic> data) {
    return CartItemModel(
      productId: data['productId']?.toString() ?? '',
      title: data['title']?.toString() ?? '',
      image: data['image']?.toString() ?? '',
      size: data['size']?.toString() ?? '',
      price: _intValue(data['price']),
      quantity: _intValue(data['quantity'], fallback: 1).clamp(1, 999),
      isBundle: data['isBundle'] == true,
      discount: data['discount']?.toString(),
    );
  }

  static int _intValue(Object? value, {int fallback = 0}) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
