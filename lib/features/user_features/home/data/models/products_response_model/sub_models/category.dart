class Category {
  final String id;
  final String name;
  final String slug;
  final bool isActive;
  final bool isHidden;
  final String imageUrl;
  final String imagePublicId;
  final String createdAt;
  final String updatedAt;

  Category({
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

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      isActive: json['isActive'] ?? false,
      isHidden: json['isHidden'] ?? false,
      imageUrl: json['imageUrl'] ?? '',
      imagePublicId: json['imagePublicId'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}