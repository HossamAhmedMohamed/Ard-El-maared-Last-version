class CategoryModel {
  final String id;
  final String name;
  final String slug;
  final bool isActive;
  final bool isHidden;
  final String? imageUrl;
  final String? imagePublicId;
  final String createdAt;
  final String updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.isActive,
    required this.isHidden,
    this.imageUrl,
    this.imagePublicId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      isActive: json['isActive'],
      isHidden: json['isHidden'],
      imageUrl: json['imageUrl'],
      imagePublicId: json['imagePublicId'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}
