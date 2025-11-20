class CreatedByModel {
  final String id;
  final String email;
  final String username;
  final String phone;
  final String password;
  final String? resetPasswordCodeExpiresAt;
  final String role;
  final String? profilePicture;
  final String? profilePicturePublicId;
  final String? otp;
  final String? otpExpiresAt;
  final String totalPoints;
  final int totalReferrals;
  final String? provider;
  final String? providerId;
  final String? nationalIdCard;
  final String? nationalIdCardPublicId;
  final String? civilIdCard;
  final String? civilIdCardPublicId;
  final String createdAt;
  final String updatedAt;

  CreatedByModel({
    required this.id,
    required this.email,
    required this.username,
    required this.phone,
    required this.password,
    this.resetPasswordCodeExpiresAt,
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

  factory CreatedByModel.fromJson(Map<String, dynamic> json) {
    return CreatedByModel(
      id: json['id'],
      email: json['email'],
      username: json['username'],
      phone: json['phone'],
      password: json['password'],
      resetPasswordCodeExpiresAt: json['resetPasswordCodeExpiresAt'],
      role: json['role'],
      profilePicture: json['profilePicture'],
      profilePicturePublicId: json['profilePicturePublicId'],
      otp: json['otp'],
      otpExpiresAt: json['otpExpiresAt'],
      totalPoints: json['totalPoints'],
      totalReferrals: json['totalReferrals'],
      provider: json['provider'],
      providerId: json['providerId'],
      nationalIdCard: json['nationalIdCard'],
      nationalIdCardPublicId: json['nationalIdCardPublicId'],
      civilIdCard: json['civilIdCard'],
      civilIdCardPublicId: json['civilIdCardPublicId'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}
