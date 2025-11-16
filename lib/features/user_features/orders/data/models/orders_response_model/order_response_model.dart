import 'package:ardualmuearid/features/user_features/orders/data/models/orders_response_model/sub_models/address_model.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/orders_response_model/sub_models/order_item_model.dart';

class OrdersResponseModel {
  String? id;
  String? orderNumber;
  String? userId;
  String? status;
  String? paymentStatus;
  String? paymentMethod;
  AddressModel? shippingAddress;
  AddressModel? billingAddress;
  List<OrderItemModel> items;
  String? subtotal;
  String? shippingCost;
  String? taxAmount;
  String? discountAmount;
  String? totalAmount;
  String? couponCode;
  String? notes;
  String? adminNotes;
  String? trackingNumber;
  String? estimatedDeliveryDate;
  String? deliveredAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  OrdersResponseModel({
    this.id,
    this.orderNumber,
    this.userId,
    this.status,
    this.paymentStatus,
    this.paymentMethod,
    this.shippingAddress,
    this.billingAddress,
    required this.items,
    this.subtotal,
    this.shippingCost,
    this.taxAmount,
    this.discountAmount,
    this.totalAmount,
    this.couponCode,
    this.notes,
    this.adminNotes,
    this.trackingNumber,
    this.estimatedDeliveryDate,
    this.deliveredAt,
    this.createdAt,
    this.updatedAt,
  });

  factory OrdersResponseModel.fromJson(Map<String, dynamic> json) {
    return OrdersResponseModel(
      id: json["id"],
      orderNumber: json["orderNumber"],
      userId: json["userId"],
      status: json["status"] ?? "",
      paymentStatus: json["paymentStatus"] ?? "",
      paymentMethod: json["paymentMethod"] ?? "",
      shippingAddress: json["shippingAddress"] != null
          ? AddressModel.fromJson(json["shippingAddress"])
          : null,
      billingAddress: json["billingAddress"] != null
          ? AddressModel.fromJson(json["billingAddress"])
          : null,
      items: json["items"] != null
          ? (json["items"] as List)
                .map((x) => OrderItemModel.fromJson(x))
                .toList()
          : [],
      subtotal: json["subtotal"] ?? "0",
      shippingCost: json["shippingCost"] ?? "0",
      taxAmount: json["taxAmount"] ?? "0",
      discountAmount: json["discountAmount"] ?? "0",
      totalAmount: json["totalAmount"] ?? "0",
      couponCode: json["couponCode"] ?? "",
      notes: json["notes"] ?? "",
      adminNotes: json["adminNotes"] ?? "",
      trackingNumber: json["trackingNumber"] ?? "",
      estimatedDeliveryDate: json["estimatedDeliveryDate"] ?? "",
      deliveredAt: json["deliveredAt"] ?? "",
      createdAt:
          DateTime.tryParse((json["createdAt"] as String)) ?? DateTime.now(),
      updatedAt:  DateTime.tryParse((json["updatedAt"] as String)) ??  DateTime.now(),
    );
  }
}
