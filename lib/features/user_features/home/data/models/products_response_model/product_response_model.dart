import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/sub_models/brand.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/sub_models/category.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/sub_models/sub_category.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/sub_models/variations.dart';

class ProductResponseModel {
  final String id;
  final String? merchantId;
  final String nameEn;
  final String nameAr;
  final String descriptionAr;
  final String descriptionEn;
  final String categoryId;
  final Category category;
  final String subCategoryId;
  final SubCategory subCategory;
  final String brandId;
  final Brand brand;
  final String price;
  final String discountedPrice;
  final int quantity;
  final String weightKg;
  final String? mainImage;
  final String? mainImagePublicId;
  final List<String> galleryImages;
  final List<String> galleryImagesPublicIds;
  final List<Variation> variations;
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

  ProductResponseModel({
    required this.id,
    this.merchantId,
    required this.nameEn,
    required this.nameAr,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.categoryId,
    required this.category,
    required this.subCategoryId,
    required this.subCategory,
    required this.brandId,
    required this.brand,
    required this.price,
    required this.discountedPrice,
    required this.quantity,
    required this.weightKg,
    this.mainImage,
    this.mainImagePublicId,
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

  factory ProductResponseModel.fromJson(Map<String, dynamic> json) {
    return ProductResponseModel(
      id: json['id'] ?? '',
      merchantId: json['merchantId'] ?? '',
      nameEn: json['name_en'] ?? '',
      nameAr: json['name_ar'] ?? '',
      descriptionAr: json['description_ar'] ?? '',
      descriptionEn: json['description_en'] ?? '',
      categoryId: json['categoryId'] ?? '',
      category:Category.fromJson(json['category'] ?? {}),
         
      subCategoryId: json['subCategoryId'] ?? '',
      subCategory:   SubCategory.fromJson(json['subCategory'] ?? {}),
         
      brandId: json['brandId'] ?? '',
      brand:  Brand.fromJson(json['brand'] ?? {}),
         
      price: json['price']?.toString() ?? '0.0',
      discountedPrice: json['discountedPrice']?.toString() ?? '0.0',
      quantity: json['quantity'] ?? 0,
      weightKg: json['weight_kg']?.toString() ?? '0.0',
      mainImage: json['mainImage'] ?? '',
      mainImagePublicId: json['mainImagePublicId'] ?? '',
      galleryImages: List<String>.from(json['galleryImages'] ?? []),
      galleryImagesPublicIds:
          List<String>.from(json['galleryImagesPublicIds'] ?? []),
      variations: (json['variations'] as List?)
              ?.map((e) => Variation.fromJson(e))
              .toList() ??
          [],
      countryAvailabilityType: json['countryAvailabilityType'] ?? '',
      availableCountries:
          List<String>.from(json['availableCountries'] ?? []),
      viewsCount: json['viewsCount'] ?? 0,
      ordersCount: json['ordersCount'] ?? 0,
      wishlistAddsCount: json['wishlistAddsCount'] ?? 0,
      avgRating: json['avgRating']?.toString() ?? '0.0',
      reviewCount: json['reviewCount'] ?? 0,
      isHidden: json['isHidden'] ?? false,
      isActive: json['isActive'] ?? false,
      isPromotable: json['isPromotable'] ?? false,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}
