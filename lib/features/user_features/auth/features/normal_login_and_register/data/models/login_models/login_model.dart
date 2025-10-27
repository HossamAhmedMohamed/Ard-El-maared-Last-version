class LoginResponseModel {
  final String accessToken;
  final String role;
  final String accountType;

  LoginResponseModel({
    required this.accessToken,
    required this.role,
    required this.accountType,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      accessToken: json['accessToken'] as String,
      role: json['role'] as String,
      accountType: json['accountType'] as String,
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
