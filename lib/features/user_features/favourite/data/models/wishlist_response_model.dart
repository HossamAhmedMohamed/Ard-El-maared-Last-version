import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';

class WishListResponseModel {
  final String id;
  final String userId;
  final String productId;
  final ProductResponseModel? product;
  final String? brandId;
  final dynamic brand;
  final String? storeId;
  final dynamic store;
  final String? realEstateId;
  final dynamic realEstate;
  final String createdAt;

  WishListResponseModel({
    required this.id,
    required this.userId,
    required this.productId,
    this.product,
    this.brandId,
    this.brand,
    this.storeId,
    this.store,
    this.realEstateId,
    this.realEstate,
    required this.createdAt,
  });

  factory WishListResponseModel.fromJson(Map<String, dynamic> json) {
    return WishListResponseModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      productId: json['productId'] ?? '',
      product: json['product'] != null
          ? ProductResponseModel.fromJson(json['product'])
          : null,
      brandId: json['brandId'] ?? '',
      brand: json['brand'] ,
      storeId: json['storeId'] ?? '',
      store: json['store'] ,
      realEstateId: json['realEstateId'] ?? '',
      realEstate: json['realEstate'] ,
      createdAt: json['createdAt'] ?? '',
    );
  }

   
}
