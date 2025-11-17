class EstatePublisher {
  final String? id;
  final String? email;
  final String? username;
  final String? phone;
  final String? role;
  final String? totalPoints;
  final String? totalReferrals;
  final String? profilePicture;
  final String? profilePicturePublicId;
  final String? createdAt;
  final String? updatedAt;

  EstatePublisher({
    this.id,
    this.email,
    this.username,
    this.phone,
    this.role,
    this.profilePicture,
    this.profilePicturePublicId,
    this.createdAt,
    this.updatedAt,
    this.totalPoints,
    this.totalReferrals,
  });

  factory EstatePublisher.fromJson(Map<String, dynamic> json) {
    return EstatePublisher(
      id: json['id'],
      email: json['email'],
      username: json['username'],
      phone: json['phone'],
      role: json['role'],
      totalPoints: json['totalPoints'],
      totalReferrals: (json['totalReferrals'] as int).toString(),
      profilePicture: json['profilePicture'],
      profilePicturePublicId: json['profilePicturePublicId'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}
