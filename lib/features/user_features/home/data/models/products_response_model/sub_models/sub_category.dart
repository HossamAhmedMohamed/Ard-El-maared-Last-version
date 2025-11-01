class SubCategory {
  final String id;
  final String name;
  final String slug;
  final bool isActive;
  final bool isHidden;
  final String categoryId;
  final String createdAt;
  final String updatedAt;

  SubCategory({
    required this.id,
    required this.name,
    required this.slug,
    required this.isActive,
    required this.isHidden,
    required this.categoryId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      isActive: json['isActive'] ?? false,
      isHidden: json['isHidden'] ?? false,
      categoryId: json['categoryId'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}