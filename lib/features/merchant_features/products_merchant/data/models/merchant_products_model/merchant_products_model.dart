class MerchantProductsModel {
  final String id;
  final String merchantId;
  final String name;
  final String description;
  final String categoryId;
  final String? subCategoryId;
  final String? brandId;
  final String price;
  final String discountedPrice;
  final int quantity;
  final String weightKg;
  final String? mainImage;
  final String? mainImagePublicId;
  final List<String> galleryImages;
  final List<String> galleryImagesPublicIds;
  final String countryAvailabilityType;
  final List<String> availableCountries;
  final int viewsCount;
  final int ordersCount;
  final int wishlistAddsCount;
  final String avgRating;
  final int reviewCount;
  final bool isHidden;
  final bool isActive;
  final bool isPromotable;
  final String createdAt;
  final String updatedAt;

  MerchantProductsModel({
    required this.id,
    required this.merchantId,
    required this.name,
    required this.description,
    required this.categoryId,
    this.subCategoryId,
    this.brandId,
    required this.price,
    required this.discountedPrice,
    required this.quantity,
    required this.weightKg,
    this.mainImage,
    this.mainImagePublicId,
    required this.galleryImages,
    required this.galleryImagesPublicIds,
    required this.countryAvailabilityType,
    required this.availableCountries,
    required this.viewsCount,
    required this.ordersCount,
    required this.wishlistAddsCount,
    required this.avgRating,
    required this.reviewCount,
    required this.isHidden,
    required this.isActive,
    required this.isPromotable,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MerchantProductsModel.fromJson(Map<String, dynamic> json) {
    return MerchantProductsModel(
      id: json['id'] ?? "",
      merchantId: json['merchantId'] ?? "",
      name: json['name'] ?? "",
      description: json['description'] ?? "",
      categoryId: json['categoryId'],
      subCategoryId: json['subCategoryId'],
      brandId: json['brandId'],
      price: json['price'] ?? "",
      discountedPrice: json['discountedPrice'] ?? "",
      quantity: json['quantity'] ?? 0,
      weightKg: json['weight_kg'] ?? "",
      mainImage: json['mainImage'] ?? "",
      mainImagePublicId: json['mainImagePublicId'],
      galleryImages: List<String>.from(json['galleryImages'] ?? []),
      galleryImagesPublicIds:
          List<String>.from(json['galleryImagesPublicIds'] ?? []),
      countryAvailabilityType: json['countryAvailabilityType'] ?? "",
      availableCountries: List<String>.from(json['availableCountries'] ?? []),
      viewsCount: json['viewsCount'],
      ordersCount: json['ordersCount'],
      wishlistAddsCount: json['wishlistAddsCount'],
      avgRating: json['avgRating'],
      reviewCount: json['reviewCount'],
      isHidden: json['isHidden'],
      isActive: json['isActive'],
      isPromotable: json['isPromotable'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'merchantId': merchantId,
      'name': name,
      'description': description,
      'categoryId': categoryId,
      'subCategoryId': subCategoryId,
      'brandId': brandId,
      'price': price,
      'discountedPrice': discountedPrice,
      'quantity': quantity,
      'weight_kg': weightKg,
      'mainImage': mainImage,
      'mainImagePublicId': mainImagePublicId,
      'galleryImages': galleryImages,
      'galleryImagesPublicIds': galleryImagesPublicIds,
      'countryAvailabilityType': countryAvailabilityType,
      'availableCountries': availableCountries,
      'viewsCount': viewsCount,
      'ordersCount': ordersCount,
      'wishlistAddsCount': wishlistAddsCount,
      'avgRating': avgRating,
      'reviewCount': reviewCount,
      'isHidden': isHidden,
      'isActive': isActive,
      'isPromotable': isPromotable,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
