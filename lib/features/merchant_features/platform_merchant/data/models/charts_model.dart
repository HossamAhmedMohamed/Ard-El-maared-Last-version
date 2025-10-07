// models/chart_data_model.dart

class ChartDataModel {
  final String category;
  final double value1;
 

  ChartDataModel({
    required this.category,
    required this.value1,
   
  });

  // Factory constructor for JSON
  factory ChartDataModel.fromJson(Map<String, dynamic> json) {
    return ChartDataModel(
      category: json['category'] as String,
      value1: (json['value1'] as num).toDouble(),
     
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category': category,
      'value1': value1,
 
    };
  }
}