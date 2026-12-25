class ProductModel {
  String? id;
  final String title;
  final String? description;
  final String? howToUse;
  final String? ingredients;
  final List<String> images;
  final List<int> price;
  final List<int?>? oldPrice;
  final List<int> qty;
  final String? discount;
  final List<String> size;
  final double? rating;
  final int? reviews;
  final String? category;
  final String availability;
  bool isBundle;
  bool isFeatured;
  bool isDraft;

  ProductModel({
    this.id,
    required this.title,
    this.description,
    this.howToUse,
    this.ingredients,
    required this.images,
    required this.price,
    this.oldPrice,
    required this.qty,
    this.discount,
    required this.size,
    this.rating,
    this.reviews,
    this.category,
    required this.availability,
    this.isBundle = false,
    this.isFeatured = false,
    this.isDraft = false,
  });

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "description": description,
      "how_to_use": howToUse,
      "ingredients": ingredients,
      "images": images,
      "price": price,
      "oldPrice": oldPrice,
      "qty": qty,
      "discount": discount,
      "size": size,
      "rating": rating ?? 0.0,
      "reviews": reviews ?? 0,
      "category": category,
      "availability": availability,
      "isBundle": isBundle,
      "isFeatured": isFeatured,
      "isDraft": isDraft,
    };
  }

  factory ProductModel.fromSnapshot(Map<String, dynamic> data, String docId) {
    return ProductModel(
      id: docId,
      title: data['title']?.toString() ?? '',
      description: data['description']?.toString() ?? '',
      howToUse: data['how_to_use']?.toString() ?? '',
      ingredients: data['ingredients']?.toString() ?? '',
      images: List<String>.from(data['images'] ?? [])
          .map(
            (image) => image
                .replaceAll('/main-products/', '/main_products/')
                .replaceAll('/essential-oils/', '/essential_oils/'),
          )
          .toList(),

      price:
          (data['price'] as List?)
              ?.map((e) => int.tryParse(e.toString()) ?? 0)
              .toList() ??
          [],

      qty:
          (data['qty'] as List?)
              ?.map((e) => int.tryParse(e.toString()) ?? 0)
              .toList() ??
          [],

      oldPrice: (data['oldPrice'] as List?)
          ?.map((e) => e == null ? null : int.tryParse(e.toString()))
          .toList(),

      discount: data['discount']?.toString(),
      size: List<String>.from(data['size'] ?? []),
      rating: double.tryParse(data['rating']?.toString() ?? '0.0') ?? 0.0,
      reviews: int.tryParse(data['reviews']?.toString() ?? '0') ?? 0,
      category: data['category']?.toString() ?? 'Uncategorized',
      availability: data['availability']?.toString() ?? 'In Stock',
      isBundle: data['isBundle'] ?? false,
      isFeatured: data['isFeatured'] ?? false,
      isDraft: data['isDraft'] == true,
    );
  }
}
