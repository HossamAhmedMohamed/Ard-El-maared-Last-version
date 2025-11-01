class Variation {
  final String id;
  final String productId;
  final String type;
  final String value;
  final String price;
  final int quantity;
  final String? image;
  final String? colorCode;
  final bool isActive;

  Variation({
    required this.id,
    required this.productId,
    required this.type,
    required this.value,
    required this.price,
    required this.quantity,
    this.image,
    this.colorCode,
    required this.isActive,
  });

  factory Variation.fromJson(Map<String, dynamic> json) {
    return Variation(
      id: json['id'] ?? '',
      productId: json['productId'] ?? '',
      type: json['type'] ?? '',
      value: json['value'] ?? '',
      price: json['price'] ?? '',
      quantity: json['quantity'] ?? 0, 
      image: json['image'] ?? '',
      colorCode: json['colorCode'] ?? '',
      isActive: json['isActive'] ?? false,
    );
  }
}
