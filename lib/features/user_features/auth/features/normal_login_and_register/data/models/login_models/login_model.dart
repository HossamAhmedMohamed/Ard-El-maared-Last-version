class LoginResponseModel {
  final String accessToken;
  final String? role;
  final String? accountType;

  LoginResponseModel({
    required this.accessToken,
      this.role,
      this.accountType,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      accessToken: json['accessToken'] as String,
      role: json['role'] ?? '',
      accountType: json['accountType'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'role': role,
      'accountType': accountType,
    };
  }
}
