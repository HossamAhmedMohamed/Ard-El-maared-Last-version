class ProfileResponseModel {
  final String id;
  final String email;
  final String username;
  final String phone;
  // final String password;
  // final DateTime? resetPasswordCodeExpiresAt;
  final String role;
  final String? profilePicture;
  final String? profilePicturePublicId;
  final String? otp;
  final DateTime? otpExpiresAt;
  final String totalPoints;
  final int totalReferrals;
  final String? provider;
  final String? providerId;
  final String? nationalIdCard;
  final String? nationalIdCardPublicId;
  final String? civilIdCard;
  final String? civilIdCardPublicId;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProfileResponseModel({
    required this.id,
    required this.email,
    required this.username,
    required this.phone,
    // required this.password,
    // this.resetPasswordCodeExpiresAt,
    required this.role,
    this.profilePicture,
    this.profilePicturePublicId,
    this.otp,
    this.otpExpiresAt,
    required this.totalPoints,
    required this.totalReferrals,
    this.provider,
    this.providerId,
    this.nationalIdCard,
    this.nationalIdCardPublicId,
    this.civilIdCard,
    this.civilIdCardPublicId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return ProfileResponseModel(
      id: json['id'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
      phone: json['phone'] as String,
      // password: json['password'] as String,
      // resetPasswordCodeExpiresAt: json['resetPasswordCodeExpiresAt'] != null
      //     ? DateTime.parse(json['resetPasswordCodeExpiresAt'])
      //     : null,
      role: json['role'] as String,
      profilePicture: json['profilePicture'] as String?,
      profilePicturePublicId: json['profilePicturePublicId'] as String?,
      otp: json['otp'] as String?,
      otpExpiresAt: json['otpExpiresAt'] != null
          ? DateTime.parse(json['otpExpiresAt'])
          : null,
      totalPoints: json['totalPoints'] as String,
      totalReferrals: json['totalReferrals'] as int,
      provider: json['provider'] as String?,
      providerId: json['providerId'] as String?,
      nationalIdCard: json['nationalIdCard'] as String?,
      nationalIdCardPublicId: json['nationalIdCardPublicId'] as String?,
      civilIdCard: json['civilIdCard'] as String?,
      civilIdCardPublicId: json['civilIdCardPublicId'] as String?,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'username': username,
      'phone': phone,
      // 'password': password,
      // 'resetPasswordCodeExpiresAt': resetPasswordCodeExpiresAt?.toIso8601String(),
      'role': role,
      'profilePicture': profilePicture,
      'profilePicturePublicId': profilePicturePublicId,
      'otp': otp,
      'otpExpiresAt': otpExpiresAt?.toIso8601String(),
      'totalPoints': totalPoints,
      'totalReferrals': totalReferrals,
      'provider': provider,
      'providerId': providerId,
      'nationalIdCard': nationalIdCard,
      'nationalIdCardPublicId': nationalIdCardPublicId,
      'civilIdCard': civilIdCard,
      'civilIdCardPublicId': civilIdCardPublicId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
