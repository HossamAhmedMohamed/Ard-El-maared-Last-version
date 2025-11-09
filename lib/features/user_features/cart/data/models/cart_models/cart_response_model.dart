import 'dart:convert';

class CartResponseModel {
  final String? id;
  final String? userId;
  final String? productId;
  final Product? product;
  final List<String>? variationIds;
  final Variation? variation;
  final int? quantity;
  final String? unitPrice;
  final String? totalPrice;
  final String? createdAt;
  final String? updatedAt;
  final List<Variation>? variations;

  CartResponseModel({
    this.id,
    this.userId,
    this.productId,
    this.product,
    this.variationIds,
    this.variation,
    this.quantity,
    this.unitPrice,
    this.totalPrice,
    this.createdAt,
    this.updatedAt,
    this.variations,
  });

  factory CartResponseModel.fromJson(Map<String, dynamic> json) {
    return CartResponseModel(
      id: json['id'],
      userId: json['userId'],
      productId: json['productId'],
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
      variationIds: json['variationIds'] != null
          ? List<String>.from(json['variationIds'])
          : null,
      variation:
          json['variation'] != null ? Variation.fromJson(json['variation']) : null,
      quantity: json['quantity'],
      unitPrice: json['unitPrice'],
      totalPrice: json['totalPrice'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      variations: json['variations'] != null
          ? (json['variations'] as List)
              .map((v) => Variation.fromJson(v))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'productId': productId,
      'product': product?.toJson(),
      'variationIds': variationIds,
      'variation': variation?.toJson(),
      'quantity': quantity,
      'unitPrice': unitPrice,
      'totalPrice': totalPrice,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'variations': variations?.map((v) => v.toJson()).toList(),
    };
  }
}

class Product {
  final String? id;
  final String? merchantId;
  final String? nameEn;
  final String? nameAr;
  final String? descriptionEn;
  final String? descriptionAr;
  final String? categoryId;
  final String? subCategoryId;
  final SubCategory? subCategory;
  final String? brandId;
  final Brand? brand;
  final String? price;
  final String? discountedPrice;
  final int? quantity;
  final String? weightKg;
  final String? mainImage;
  final String? mainImagePublicId;
  final List<String>? galleryImages;
  final List<String>? galleryImagesPublicIds;
  final List<Variation>? variations;
  final String? countryAvailabilityType;
  final List<String>? availableCountries;
  final int? viewsCount;
  final int? ordersCount;
  final int? wishlistAddsCount;
  final String? avgRating;
  final int? reviewCount;
  final bool? isHidden;
  final bool? isActive;
  final bool? isPromotable;
  final String? createdAt;
  final String? updatedAt;

  Product({
    this.id,
    this.merchantId,
    this.nameEn,
    this.nameAr,
    this.descriptionEn,
    this.descriptionAr,
    this.categoryId,
    this.subCategoryId,
    this.subCategory,
    this.brandId,
    this.brand,
    this.price,
    this.discountedPrice,
    this.quantity,
    this.weightKg,
    this.mainImage,
    this.mainImagePublicId,
    this.galleryImages,
    this.galleryImagesPublicIds,
    this.variations,
    this.countryAvailabilityType,
    this.availableCountries,
    this.viewsCount,
    this.ordersCount,
    this.wishlistAddsCount,
    this.avgRating,
    this.reviewCount,
    this.isHidden,
    this.isActive,
    this.isPromotable,
    this.createdAt,
    this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      merchantId: json['merchantId'],
      nameEn: json['name_en'],
      nameAr: json['name_ar'],
      descriptionEn: json['description_en'],
      descriptionAr: json['description_ar'],
      categoryId: json['categoryId'],
      subCategoryId: json['subCategoryId'],
      subCategory: json['subCategory'] != null
          ? SubCategory.fromJson(json['subCategory'])
          : null,
      brandId: json['brandId'],
      brand: json['brand'] != null ? Brand.fromJson(json['brand']) : null,
      price: json['price'],
      discountedPrice: json['discountedPrice'],
      quantity: json['quantity'],
      weightKg: json['weight_kg'],
      mainImage: json['mainImage'],
      mainImagePublicId: json['mainImagePublicId'],
      galleryImages: json['galleryImages'] != null
          ? List<String>.from(json['galleryImages'])
          : [],
      galleryImagesPublicIds: json['galleryImagesPublicIds'] != null
          ? List<String>.from(json['galleryImagesPublicIds'])
          : [],
      variations: json['variations'] != null
          ? (json['variations'] as List)
              .map((v) => Variation.fromJson(v))
              .toList()
          : [],
      countryAvailabilityType: json['countryAvailabilityType'],
      availableCountries: json['availableCountries'] != null
          ? List<String>.from(json['availableCountries'])
          : [],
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
      'name_en': nameEn,
      'name_ar': nameAr,
      'description_en': descriptionEn,
      'description_ar': descriptionAr,
      'categoryId': categoryId,
      'subCategoryId': subCategoryId,
      'subCategory': subCategory?.toJson(),
      'brandId': brandId,
      'brand': brand?.toJson(),
      'price': price,
      'discountedPrice': discountedPrice,
      'quantity': quantity,
      'weight_kg': weightKg,
      'mainImage': mainImage,
      'mainImagePublicId': mainImagePublicId,
      'galleryImages': galleryImages,
      'galleryImagesPublicIds': galleryImagesPublicIds,
      'variations': variations?.map((v) => v.toJson()).toList(),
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

class SubCategory {
  final String? id;
  final String? name;
  final String? slug;
  final bool? isActive;
  final bool? isHidden;
  final String? categoryId;
  final String? createdAt;
  final String? updatedAt;

  SubCategory({
    this.id,
    this.name,
    this.slug,
    this.isActive,
    this.isHidden,
    this.categoryId,
    this.createdAt,
    this.updatedAt,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      isActive: json['isActive'],
      isHidden: json['isHidden'],
      categoryId: json['categoryId'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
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
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class Brand {
  final String? id;
  final String? name;
  final String? slug;
  final String? description;
  final String? logoPublicId;
  final String? logoUrl;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;

  Brand({
    this.id,
    this.name,
    this.slug,
    this.description,
    this.logoPublicId,
    this.logoUrl,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Brand.fromJson(Map<String, dynamic> json) {
    return Brand(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      description: json['description'],
      logoPublicId: json['logoPublicId'],
      logoUrl: json['logoUrl'],
      isActive: json['isActive'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'logoPublicId': logoPublicId,
      'logoUrl': logoUrl,
      'isActive': isActive,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class Variation {
  final String? id;
  final String? productId;
  final String? type;
  final String? value;
  final String? price;
  final int? quantity;
  final String? image;
  final String? colorCode;
  final bool? isActive;

  Variation({
    this.id,
    this.productId,
    this.type,
    this.value,
    this.price,
    this.quantity,
    this.image,
    this.colorCode,
    this.isActive,
  });

  factory Variation.fromJson(Map<String, dynamic> json) {
    return Variation(
      id: json['id'],
      productId: json['productId'],
      type: json['type'],
      value: json['value'],
      price: json['price'],
      quantity: json['quantity'],
      image: json['image'],
      colorCode: json['colorCode'],
      isActive: json['isActive'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'type': type,
      'value': value,
      'price': price,
      'quantity': quantity,
      'image': image,
      'colorCode': colorCode,
      'isActive': isActive,
    };
  }
}

// Helper functions
CartResponseModel cartResponseModelFromJson(String str) =>
    CartResponseModel.fromJson(json.decode(str));

String cartResponseModelToJson(CartResponseModel data) =>
    json.encode(data.toJson());
