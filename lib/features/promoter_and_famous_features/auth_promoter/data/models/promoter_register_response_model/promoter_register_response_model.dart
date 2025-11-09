class PromoteRegisterResponse {
  final String message;
  final String promoterId;

  PromoteRegisterResponse({
    required this.message,
    required this.promoterId,
  });

  factory PromoteRegisterResponse.fromJson(Map<String, dynamic> json) {
    return PromoteRegisterResponse(
      message: json['message'] ?? '',
      promoterId: json['promoterId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'promoterId': promoterId,
    };
  }
}
