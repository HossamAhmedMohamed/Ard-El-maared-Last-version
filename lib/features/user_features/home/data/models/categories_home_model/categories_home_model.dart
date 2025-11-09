class CategoryHomeModel {
  final String id;
  final String name;
  final String slug;
  final bool isActive;
  final bool isHidden;
  final String imageUrl;
  final String imagePublicId;
  final DateTime createdAt;
  final DateTime updatedAt;

  CategoryHomeModel({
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

  factory CategoryHomeModel.fromJson(Map<String, dynamic> json) {
    return CategoryHomeModel(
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
