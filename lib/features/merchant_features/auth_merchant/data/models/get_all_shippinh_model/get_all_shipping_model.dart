class GetAllShippingCompainesResponseModel {
  final String id;
  final String name;
  final String email;
  final String? resetPasswordCodeExpiresAt;
  final String phone;
  final String address;
  final String description;
  final List<String> countries;
  final String shippingCost;
  final List<String> serviceRestrictions;
  final String monthlyEarnings;
  final int monthlyOrders;
  final bool isActive;
  final bool isHidden;
  final String createdAt;
  final String updatedAt;

  GetAllShippingCompainesResponseModel({
    required this.id,
    required this.name,
    required this.email,
    this.resetPasswordCodeExpiresAt,
    required this.phone,
    required this.address,
    required this.description,
    required this.countries,
    required this.shippingCost,
    required this.serviceRestrictions,
    required this.monthlyEarnings,
    required this.monthlyOrders,
    required this.isActive,
    required this.isHidden,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GetAllShippingCompainesResponseModel.fromJson(Map<String, dynamic> json) {
    return GetAllShippingCompainesResponseModel(
      id: json['id'],
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      resetPasswordCodeExpiresAt: json['resetPasswordCodeExpiresAt'] ?? "",
      phone: json['phone'] ?? "",
      address: json['address'] ?? "",
      description: json['description'] ?? "",
      countries: List<String>.from(json['countries'] ?? []),
      shippingCost: json['shippingCost'] ?? "",
      serviceRestrictions: List<String>.from(json['serviceRestrictions'] ?? []),
      monthlyEarnings: json['monthlyEarnings'] ?? "",
      monthlyOrders: json['monthlyOrders'] ?? "",
      isActive: json['isActive'] ?? false,
      isHidden: json['isHidden'] ?? false,
      createdAt: json['createdAt'] ?? "",
      updatedAt: json['updatedAt'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "resetPasswordCodeExpiresAt": resetPasswordCodeExpiresAt,
      "phone": phone,
      "address": address,
      "description": description,
      "countries": countries,
      "shippingCost": shippingCost,
      "serviceRestrictions": serviceRestrictions,
      "monthlyEarnings": monthlyEarnings,
      "monthlyOrders": monthlyOrders,
      "isActive": isActive,
      "isHidden": isHidden,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
    };
  }
}
