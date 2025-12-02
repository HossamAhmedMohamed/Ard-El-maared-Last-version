 

class BrandResponseModel {
  final String id;
  final String? name;
  final String slug;
  final String? description;
  final String? logoPublicId;
  final String? logoUrl;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  BrandResponseModel({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.logoPublicId,
    this.logoUrl,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BrandResponseModel.fromJson(Map<String, dynamic> json) {
    return BrandResponseModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'],
      logoPublicId: json['logoPublicId'],
      logoUrl: json['logoUrl'] ?? "",
      isActive: json['isActive'] ?? false,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "slug": slug,
      "description": description,
      "logoPublicId": logoPublicId,
      "logoUrl": logoUrl,
      "isActive": isActive,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
    };
  }

   
}

 