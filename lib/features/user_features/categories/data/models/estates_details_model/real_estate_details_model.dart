import 'package:ardualmuearid/features/user_features/categories/data/models/estates_details_model/sub_models.dart/estate_category.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/estates_details_model/sub_models.dart/estate_details.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/estates_details_model/sub_models.dart/estate_location.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/estates_details_model/sub_models.dart/estate_publisher.dart';

class RealEstatesDetailsItemModel {
  final String? id;
  final String? type;
  final String? title;
  final String? price;
  final int? views;
  final String? description;
  final EstateDetails? details;
  final EstateLocation? location;
  final String? categoryId;
  final EstateCategory? category;
  final String? subCategoryId;
  final dynamic subCategory;
  final String? publisherId;
  final EstatePublisher? publisher;
  final String? whatsapp;
  final String? phone;
  final bool? isFavorite;
  final String? mainImageUrl;
  final String? mainImagePublicId;
  final List<String>? galleryImageUrls;
  final List<String>? galleryImagePublicIds;
  final String? createdAt;
  final String? updatedAt;

  RealEstatesDetailsItemModel({
    this.id,
    this.type,
    this.title,
    this.price,
    this.views,
    this.description,
    this.details,
    this.location,
    this.categoryId,
    this.category,
    this.subCategoryId,
    this.subCategory,
    this.publisherId,
    this.publisher,
    this.whatsapp,
    this.phone,
    this.isFavorite,
    this.mainImageUrl,
    this.mainImagePublicId,
    this.galleryImageUrls,
    this.galleryImagePublicIds,
    this.createdAt,
    this.updatedAt,
  });

  factory RealEstatesDetailsItemModel.fromJson(Map<String, dynamic> json) {
    return RealEstatesDetailsItemModel(
      id: json['id'],
      type: json['type'],
      title: json['title'],
      price: json['price'],
      views: json['views'],
      description: json['description'],
      details:
          json['details'] != null ? EstateDetails.fromJson(json['details']) : null,
      location: json['location'] != null
          ? EstateLocation.fromJson(json['location'])
          : null,
      categoryId: json['categoryId'],
      category: json['category'] != null
          ? EstateCategory.fromJson(json['category'])
          : null,
      subCategoryId: json['subCategoryId'],
      subCategory: json['subCategory'],
      publisherId: json['publisherId'],
      publisher: json['publisher'] != null
          ? EstatePublisher.fromJson(json['publisher'])
          : null,
      whatsapp: json['whatsapp'],
      phone: json['phone'],
      isFavorite: json['isFavorite'],
      mainImageUrl: json['mainImageUrl'],
      mainImagePublicId: json['mainImagePublicId'],
      galleryImageUrls:
          json['galleryImageUrls'] != null ? List<String>.from(json['galleryImageUrls']) : [],
      galleryImagePublicIds: json['galleryImagePublicIds'] != null
          ? List<String>.from(json['galleryImagePublicIds'])
          : [],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}
