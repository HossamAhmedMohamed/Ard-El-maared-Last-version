class SubCategoriesModel {
  final String id;
  final String name;
  final String slug;
  final bool isActive;
  final bool isHidden;
  final String categoryId;
  final CategoryModel category;
  final DateTime createdAt;
  final DateTime updatedAt;

  SubCategoriesModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.isActive,
    required this.isHidden,
    required this.categoryId,
    required this.category,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubCategoriesModel.fromJson(Map<String, dynamic> json) {
    return SubCategoriesModel(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      slug: json['slug'] ?? "",
      isActive: json['isActive'] ?? false,
      isHidden: json['isHidden'] ?? false,
      categoryId: json['categoryId'] ?? "",
      category: CategoryModel.fromJson(json['category'] ?? {}),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'isActive': isActive,
      'isHidden': isHidden,
      'categoryId': categoryId,
      'category': category.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

class CategoryModel {
  final String id;
  final String name;
  final String slug;
  final bool isActive;
  final bool isHidden;
  final String imageUrl;
  final String imagePublicId;
  final DateTime createdAt;
  final DateTime updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.isActive,
    required this.isHidden,
    required this.imageUrl,
    required this.imagePublicId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      slug: json['slug'] ?? "",
      isActive: json['isActive'] ?? false,
      isHidden: json['isHidden'] ?? false,
      imageUrl: json['imageUrl'] ?? "",
      imagePublicId: json['imagePublicId'] ?? "",
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'isActive': isActive,
      'isHidden': isHidden,
      'imageUrl': imageUrl,
      'imagePublicId': imagePublicId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
