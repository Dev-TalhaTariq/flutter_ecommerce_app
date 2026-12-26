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
      categoryName: "Joints & Muscles",
    ),
    HealthConcernModel(
      name: "Cervical Pain",
      image: healthConcern2,
      categoryName: "Joints & Muscles",
    ),
    HealthConcernModel(
      name: "Headache",
      image: healthConcern3,
      categoryName: "Headache",
    ),
    HealthConcernModel(
      name: "Diabetic Neuropathy",
      image: healthConcern4,
      categoryName: "Neuropathy",
    ),
    HealthConcernModel(
      name: "Muscular Pain",
      image: healthConcern5,
      categoryName: "Joints & Muscles",
    ),
    HealthConcernModel(
      name: "Depression",
      image: healthConcern6,
      categoryName: "Depression & Anxiety",
    ),
  ];
}
