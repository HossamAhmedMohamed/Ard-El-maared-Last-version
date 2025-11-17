class LoginResponseModel {
  final String accessToken;
  final String? role;
  final String? userName;

  LoginResponseModel({
    required this.accessToken,
      this.role,
      this.userName,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      accessToken: json['accessToken'] as String,
      role: json['role'] ?? '',
      userName: json['username'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'role': role,
      'username': userName,
    };
  }
}
