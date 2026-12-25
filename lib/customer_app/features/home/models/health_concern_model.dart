import 'package:new_ecommerce_app/shared/constants/image_addresses.dart';

class HealthConcernModel {
  final String name;
  final String image;
  final String categoryName;

  const HealthConcernModel({
    required this.name,
    required this.image,
    required this.categoryName,
  });

  static const List<HealthConcernModel> list = [
    HealthConcernModel(
        name: "Knee Pain",
        image: healthConcern1,
        categoryName: "Joints & Muscles"),
    HealthConcernModel(
        name: "Cervical Pain",
        image: healthConcern2,
        categoryName: "Joints & Muscles"),
    HealthConcernModel(
        name: "Headache", image: healthConcern3, categoryName: "Headache"),
    HealthConcernModel(
        name: "Sciatica Pain",
        image: healthConcern4,
        categoryName: "Sciatica"),
    HealthConcernModel(
        name: "Diabetic Neuropathy",
        image: healthConcern5,
        categoryName: "Neuropathy"),
    HealthConcernModel(
        name: "Muscular Pain",
        image: healthConcern6,
        categoryName: "Joints & Muscles"),
    HealthConcernModel(
        name: "Psoriasis",
        image: healthConcern7,
        categoryName: "Skin Care"),
    HealthConcernModel(
        name: "Depression",
        image: healthConcern8,
        categoryName: "Depression & Anxiety"),
    HealthConcernModel(
        name: "Piles",
        image: healthConcern9,
        categoryName: "Stomach & Piles"),
  ];
}