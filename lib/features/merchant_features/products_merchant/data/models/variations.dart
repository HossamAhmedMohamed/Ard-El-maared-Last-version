// // lib/features/products/data/models/product_variation_model.dart

// class ProductVariationModel {
//   final String type; 
//   final String value; 
//   final String? code; 
//   final double price;
//   final int quantity;
 

//   ProductVariationModel({
//     required this.type,
//     required this.value,
//     this.code,
//     required this.price,
//     required this.quantity,
 
//   });

//   Map<String, dynamic> toJson() {
//     return {
//       'type': type,
//       'value': value,
//       if (code != null) 'code': code,
//       'price': price,
//       'quantity': quantity,
//     };
//   }

//   ProductVariationModel copyWith({
//     String? type,
//     String? value,
//     String? code,
//     double? price,
//     int? quantity,
//     String? sku,
//   }) {
//     return ProductVariationModel(
//       type: type ?? this.type,
//       value: value ?? this.value,
//       code: code ?? this.code,
//       price: price ?? this.price,
//       quantity: quantity ?? this.quantity,
//     );
//   }
// }