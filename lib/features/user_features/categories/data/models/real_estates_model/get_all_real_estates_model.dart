class RealEstateResponseModel {
  final String? id;
  final String? type;
  final String? title;
  final String? price;
  final int? views;
  final String? description;
  final Details? details;
  final LocationModel? location;
  final String? categoryId;
  final String? subCategoryId;
  final String? publisherId;
  final String? whatsapp;
  final String? phone;
  final bool? isFavorite;
  final String? mainImageUrl;
  final String? mainImagePublicId;
  final List<String>? galleryImageUrls;
  final List<String>? galleryImagePublicIds;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  RealEstateResponseModel({
    this.id,
    this.type,
    this.title,
    this.price,
    this.views,
    this.description,
    this.details,
    this.location,
    this.categoryId,
    this.subCategoryId,
    this.publisherId,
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

  factory RealEstateResponseModel.fromJson(Map<String, dynamic> json) {
    return RealEstateResponseModel(
      id: json['id'],
      type: json['type'],
      title: json['title'],
      price: json['price'],
      views: json['views'],
      description: json['description'],
      details: json['details'] != null ? Details.fromJson(json['details']) : null,
      location: json['location'] != null ? LocationModel.fromJson(json['location']) : null,
      categoryId: json['categoryId'],
      subCategoryId: json['subCategoryId'],
      publisherId: json['publisherId'],
      whatsapp: json['whatsapp'],
      phone: json['phone'],
      isFavorite: json['isFavorite'],
      mainImageUrl: json['mainImageUrl'],
      mainImagePublicId: json['mainImagePublicId'],
      galleryImageUrls:
          json['galleryImageUrls'] != null ? List<String>.from(json['galleryImageUrls']) : [],
      galleryImagePublicIds:
          json['galleryImagePublicIds'] != null ? List<String>.from(json['galleryImagePublicIds']) : [],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'price': price,
      'views': views,
      'description': description,
      'details': details?.toJson(),
      'location': location?.toJson(),
      'categoryId': categoryId,
      'subCategoryId': subCategoryId,
      'publisherId': publisherId,
      'whatsapp': whatsapp,
      'phone': phone,
      'isFavorite': isFavorite,
      'mainImageUrl': mainImageUrl,
      'mainImagePublicId': mainImagePublicId,
      'galleryImageUrls': galleryImageUrls,
      'galleryImagePublicIds': galleryImagePublicIds,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}

class Details {
  final int? area;
  final int? rooms;
  final bool? elevator;
  final int? bathrooms;
  final int? floorNumber;
  final int? apartmentsPerFloor;

  Details({
    this.area,
    this.rooms,
    this.elevator,
    this.bathrooms,
    this.floorNumber,
    this.apartmentsPerFloor,
  });

  factory Details.fromJson(Map<String, dynamic> json) {
    return Details(
      area: json['area'],
      rooms: json['rooms'],
      elevator: json['elevator'],
      bathrooms: json['bathrooms'],
      floorNumber: json['floorNumber'],
      apartmentsPerFloor: json['apartmentsPerFloor'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'area': area,
      'rooms': rooms,
      'elevator': elevator,
      'bathrooms': bathrooms,
      'floorNumber': floorNumber,
      'apartmentsPerFloor': apartmentsPerFloor,
    };
  }
}

class LocationModel {
  final double? lat;
  final double? lng;
  final String? address;

  LocationModel({
    this.lat,
    this.lng,
    this.address,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
      'address': address,
    };
  }
}
