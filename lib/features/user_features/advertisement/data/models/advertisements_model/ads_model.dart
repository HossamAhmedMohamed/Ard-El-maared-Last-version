import 'package:ardualmuearid/features/user_features/advertisement/data/models/advertisements_model/sub_models/created_by_model.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/sub_categories_model/sub_categories_model.dart';

class AdvertisementsModel {
  final String id;
  final String titleAr;
  final String descriptionAr;
  final String productPrice;
  final String currency;
  final String categoryId;
  final CategoryModel category;
  final List<String> targetCountries;
  final List<String> targetGovernorates;
  final String status;
  final String type;
  final String categoryType;
  final String createdByUserId;
  final CreatedByModel createdBy;
  final String? approvedByAdminId;
  final dynamic approvedByAdmin;
  final String? approvedAt;
  final String? rejectionReason;
  final List<String> imageUrls;
  final List<String> imagePublicIds;
  final String? videoUrl;
  final String? videoPublicId;
  final int viewsCount;
  final int contactCount;
  final int clicksCount;
  final String? startDate;
  final String? endDate;
  final String? adPrice;
  final dynamic appLocation;
  final dynamic bannerSize;
  final int displayOrder;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  AdvertisementsModel({
    required this.id,
    required this.titleAr,
    required this.descriptionAr,
    required this.productPrice,
    required this.currency,
    required this.categoryId,
    required this.category,
    required this.targetCountries,
    required this.targetGovernorates,
    required this.status,
    required this.type,
    required this.categoryType,
    required this.createdByUserId,
    required this.createdBy,
    this.approvedByAdminId,
    this.approvedByAdmin,
    this.approvedAt,
    this.rejectionReason,
    required this.imageUrls,
    required this.imagePublicIds,
    this.videoUrl,
    this.videoPublicId,
    required this.viewsCount,
    required this.contactCount,
    required this.clicksCount,
    this.startDate,
    this.endDate,
    this.adPrice,
    this.appLocation,
    this.bannerSize,
    required this.displayOrder,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AdvertisementsModel.fromJson(Map<String, dynamic> json) {
    return AdvertisementsModel(
      id: json['id'],
      titleAr: json['title_ar'],
      descriptionAr: json['description_ar'],
      productPrice: json['productPrice'],
      currency: json['currency'],
      categoryId: json['categoryId'],
      category: CategoryModel.fromJson(json['category']),
      targetCountries: List<String>.from(json['targetCountries']),
      targetGovernorates: List<String>.from(json['targetGovernorates']),
      status: json['status'],
      type: json['type'],
      categoryType: json['categoryType'],
      createdByUserId: json['createdByUserId'],
      createdBy: CreatedByModel.fromJson(json['createdBy']),
      approvedByAdminId: json['approvedByAdminId'],
      approvedByAdmin: json['approvedByAdmin'],
      approvedAt: json['approvedAt'],
      rejectionReason: json['rejectionReason'],
      imageUrls: List<String>.from(json['imageUrls'] ?? []),
      imagePublicIds: List<String>.from(json['imagePublicIds']),
      videoUrl: json['videoUrl'],
      videoPublicId: json['videoPublicId'],
      viewsCount: json['viewsCount'],
      contactCount: json['contactCount'],
      clicksCount: json['clicksCount'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      adPrice: json['adPrice'],
      appLocation: json['appLocation'],
      bannerSize: json['bannerSize'],
      displayOrder: json['displayOrder'],
      isActive: json['isActive'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}
