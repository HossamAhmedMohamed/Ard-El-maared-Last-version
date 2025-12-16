class MerchantSingleProductModel {
  final String id;
  final String merchantId;
  final String name;
  final String description;
  final String categoryId;
  final String? subCategoryId;
  final String? subCategory;
  final String? brandId;
  final String? brand;
  final String price;
  final String? discountedPrice;
  final int quantity;
  final String weightKg;
  final String? mainImage;
  final String? mainImagePublicId;
  final List<String> galleryImages;
  final List<String> galleryImagesPublicIds;
  final List<ProductVariationModel> variations;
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

  MerchantSingleProductModel({
    required this.id,
    required this.merchantId,
    required this.name,
    required this.description,
    required this.categoryId,
    required this.subCategoryId,
    required this.subCategory,
    required this.brandId,
    required this.brand,
    required this.price,
    required this.discountedPrice,
    required this.quantity,
    required this.weightKg,
    required this.mainImage,
    required this.mainImagePublicId,
    required this.galleryImages,
    required this.galleryImagesPublicIds,
    required this.variations,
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

  factory MerchantSingleProductModel.fromJson(Map<String, dynamic> json) {
    return MerchantSingleProductModel(
      id: json["id"],
      merchantId: json["merchantId"],
      name: json["name"],
      description: json["description"],
      categoryId: json["categoryId"],
      subCategoryId: json["subCategoryId"],
      subCategory: json["subCategory"],
      brandId: json["brandId"],
      brand: json["brand"],
      price: json["price"],
      discountedPrice: json["discountedPrice"],
      quantity: json["quantity"],
      weightKg: json["weight_kg"],
      mainImage: json["mainImage"],
      mainImagePublicId: json["mainImagePublicId"],
      galleryImages: List<String>.from(json["galleryImages"].map((x) => x) ?? []),
      galleryImagesPublicIds:
          List<String>.from(json["galleryImagesPublicIds"].map((x) => x)),
      variations: List<ProductVariationModel>.from(
        json["variations"].map((x) => ProductVariationModel.fromJson(x)),
      ),
      countryAvailabilityType: json["countryAvailabilityType"],
      availableCountries:
          List<String>.from(json["availableCountries"].map((x) => x)),
      viewsCount: json["viewsCount"],
      ordersCount: json["ordersCount"],
      wishlistAddsCount: json["wishlistAddsCount"],
      avgRating: json["avgRating"],
      reviewCount: json["reviewCount"],
      isHidden: json["isHidden"],
      isActive: json["isActive"],
      isPromotable: json["isPromotable"],
      createdAt: json["createdAt"],
      updatedAt: json["updatedAt"],
    );
  }
}

class ProductVariationModel {
  final String? id;
  final String? productId;
  final String type;
  final String value;
  final String price;
  final int quantity;
  final String? image;
  final String? colorCode;
  final bool? isActive;

  ProductVariationModel({
     this.id,
     this.productId,
    required this.type,
    required this.value,
    required this.price,
    required this.quantity,
      this.image,
     this.colorCode,
     this.isActive,
  });

  factory ProductVariationModel.fromJson(Map<String, dynamic> json) {
    return ProductVariationModel(
      id: json["id"],
      productId: json["productId"],
      type: json["type"],
      value: json["value"],
      price: json["price"],
      quantity: json["quantity"],
      image: json["image"],
      colorCode: json["colorCode"],
      isActive: json["isActive"],
    );
  }

  Map<String, dynamic> toJson() => {

        "type": type,
        "value": value,
        "price": price,
        "quantity": quantity,
        "colorCode": colorCode,
 
      };

  ProductVariationModel copyWith({
    String? id,
    String? productId,
    String? type,
    String? value,
    String? price,
    int? quantity,
    String? colorCode,
    bool? isActive,
  }) =>
      ProductVariationModel(
        type: type ?? this.type,
        value: value ?? this.value,
        price: price ?? this.price,
        quantity: quantity ?? this.quantity,
        colorCode: colorCode ?? this.colorCode,
      );
}
