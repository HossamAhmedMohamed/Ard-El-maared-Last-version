import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';

class OrderItemModel {
  String? id;
  String? orderId;
  String? productId;
  ProductResponseModel? product;
  String? variationId;
  Variation? variation;
  int? quantity;
  String? unitPrice;
  String? totalPrice;
  String? productName;
  String? productImage;
  String? variationDetails;
  String? merchantId;
  String? itemStatus;

  OrderItemModel({
    this.id,
    this.orderId,
    this.productId,
    this.product,
    this.variationId,
    this.variation,
    this.quantity,
    this.unitPrice,
    this.totalPrice,
    this.productName,
    this.productImage,
    this.variationDetails,
    this.merchantId,
    this.itemStatus,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json["id"],
      orderId: json["orderId"] ?? "",
      productId: json["productId"] ?? "",
      product:
          json["product"] != null ? ProductResponseModel.fromJson(json["product"]) : null,
      variationId: json["variationId"] ?? "",
      variation: json["variation"] != null
          ? Variation.fromJson(json["variation"])
          : null,
      quantity: json["quantity"] ?? 0,
      unitPrice: json["unitPrice"] ?? "",
      totalPrice: json["totalPrice"] ?? "",
      productName: json["productName"] ?? "",
      productImage: json["productImage"] ?? "",
      variationDetails: json["variationDetails"] ?? "",
      merchantId: json["merchantId"] ?? "",
      itemStatus: json["itemStatus"] ?? "",
    );
  }

   
}
