class EstateCategory {
  final String? id;
  final String? name;
  final String? slug;
  final bool? isActive;
  final bool? isHidden;
  final String? imageUrl;
  final String? imagePublicId;
  final String? createdAt;
  final String? updatedAt;

  EstateCategory({
    this.id,
    this.name,
    this.slug,
    this.isActive,
    this.isHidden,
    this.imageUrl,
    this.imagePublicId,
    this.createdAt,
    this.updatedAt,
  });

  factory EstateCategory.fromJson(Map<String, dynamic> json) {
    return EstateCategory(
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
