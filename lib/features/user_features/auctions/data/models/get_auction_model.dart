class GetAuctionModel {
  final String id;
  final String name;
  final String description;
  final String sellerUserId;
  final Seller seller;
  final String sourceType;
  final String approvalStatus;
  final String? approvedByAdminId;
  final dynamic approvedByAdmin;
  final String? approvedAt;
  final String? rejectionReason;
  final String mainImage;
  final String mainImagePublicId;
  final List<String> galleryImages;
  final List<String> galleryImagesPublicIds;
  final String estimatedValue;
  final String categoryId;
  final Category category;
  final String brandId;
  final Brand brand;
  final String condition;
  final String? provenance;
  final String? adminNotes;
  final String createdAt;
  final String updatedAt;

  GetAuctionModel({
    required this.id,
    required this.name,
    required this.description,
    required this.sellerUserId,
    required this.seller,
    required this.sourceType,
    required this.approvalStatus,
    required this.approvedByAdminId,
    required this.approvedByAdmin,
    required this.approvedAt,
    required this.rejectionReason,
    required this.mainImage,
    required this.mainImagePublicId,
    required this.galleryImages,
    required this.galleryImagesPublicIds,
    required this.estimatedValue,
    required this.categoryId,
    required this.category,
    required this.brandId,
    required this.brand,
    required this.condition,
    required this.provenance,
    required this.adminNotes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GetAuctionModel.fromJson(Map<String, dynamic> json) {
    return GetAuctionModel(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      sellerUserId: json["sellerUserId"] ?? "",
      seller: Seller.fromJson(json["seller"] ?? {}),
      sourceType: json["sourceType"] ?? "",
      approvalStatus: json["approvalStatus"] ?? "",
      approvedByAdminId: json["approvedByAdminId"] ?? "",
      approvedByAdmin: json["approvedByAdmin"] ?? "",
      approvedAt: json["approvedAt"] ?? "",
      rejectionReason: json["rejectionReason"] ?? "",
      mainImage: json["mainImage"] ?? "",
      mainImagePublicId: json["mainImagePublicId"] ?? "",
      galleryImages: List<String>.from(json["galleryImages"] ?? []),
      galleryImagesPublicIds: List<String>.from(json["galleryImagesPublicIds"] ?? []),
      estimatedValue: json["estimatedValue"] ?? "",
      categoryId: json["categoryId"] ?? "",
      category: Category.fromJson(json["category"] ?? {}),
      brandId: json["brandId"] ?? "",
      brand: Brand.fromJson(json["brand"] ?? {}),
      condition: json["condition"] ?? "",
      provenance: json["provenance"] ?? "",
      adminNotes: json["adminNotes"] ?? "",
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
    );
  }
}

class Seller {
  final String id;
  final String email;
  final String username;
  final String phone;
  final String password;
  final String? resetPasswordCodeExpiresAt;
  final String role;
  final String? profilePicture;
  final String? profilePicturePublicId;
  final String? otp;
  final String? otpExpiresAt;
  final String totalPoints;
  final int totalReferrals;
  final String? provider;
  final String? providerId;
  final String? nationalIdCard;
  final String? nationalIdCardPublicId;
  final String? civilIdCard;
  final String? civilIdCardPublicId;
  final String createdAt;
  final String updatedAt;

  Seller({
    required this.id,
    required this.email,
    required this.username,
    required this.phone,
    required this.password,
    required this.resetPasswordCodeExpiresAt,
    required this.role,
    required this.profilePicture,
    required this.profilePicturePublicId,
    required this.otp,
    required this.otpExpiresAt,
    required this.totalPoints,
    required this.totalReferrals,
    required this.provider,
    required this.providerId,
    required this.nationalIdCard,
    required this.nationalIdCardPublicId,
    required this.civilIdCard,
    required this.civilIdCardPublicId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Seller.fromJson(Map<String, dynamic> json) {
    return Seller(
      id: json["id"] ?? "",
      email: json["email"] ?? "",
      username: json["username"] ?? "",
      phone: json["phone"] ?? "",
      password: json["password"] ?? "",
      resetPasswordCodeExpiresAt: json["resetPasswordCodeExpiresAt"] ?? "",
      role: json["role"] ?? "",
      profilePicture: json["profilePicture"] ?? "",
      profilePicturePublicId: json["profilePicturePublicId"] ?? "",
      otp: json["otp"] ?? "",
      otpExpiresAt: json["otpExpiresAt"] ?? "",
      totalPoints: json["totalPoints"] ?? "",
      totalReferrals: json["totalReferrals"] ?? "",
      provider: json["provider"] ?? "",
      providerId: json["providerId"] ?? "",
      nationalIdCard: json["nationalIdCard"] ?? "",
      nationalIdCardPublicId: json["nationalIdCardPublicId"] ?? "",
      civilIdCard: json["civilIdCard"] ?? "",
      civilIdCardPublicId: json["civilIdCardPublicId"] ?? "",
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
    );
  }
}

class Category {
  final String id;
  final String name;
  final String slug;
  final bool isActive;
  final bool isHidden;
  final String? imageUrl;
  final String? imagePublicId;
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
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      slug: json["slug"] ?? "",
      isActive: json["isActive"] ?? "",
      isHidden: json["isHidden"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
      imagePublicId: json["imagePublicId"] ?? "",
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
    );
  }
}

class Brand {
  final String id;
  final String name;
  final String slug;
  final String description;
  final String logoPublicId;
  final String logoUrl;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  Brand({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.logoPublicId,
    required this.logoUrl,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Brand.fromJson(Map<String, dynamic> json) {
    return Brand(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      slug: json["slug"] ?? "",
      description: json["description"] ?? "",
      logoPublicId: json["logoPublicId"] ?? "",
      logoUrl: json["logoUrl"] ?? "",
      isActive: json["isActive"] ?? false,
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
    );
  }
}
