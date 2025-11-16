class AddressModel {
  String? city;
  String? email;
  String? phone;
  String? state;
  String? country;
  String? fullName;
  String? postalCode;
  String? addressLine1;
  String? addressLine2;

  AddressModel({
    this.city,
    this.email,
    this.phone,
    this.state,
    this.country,
    this.fullName,
    this.postalCode,
    this.addressLine1,
    this.addressLine2,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      city: json["city"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      state: json["state"] ?? "",
      country: json["country"] ?? "",
      fullName: json["fullName"] ?? "",
      postalCode: json["postalCode"] ?? "",
      addressLine1: json["addressLine1"] ?? "",
      addressLine2: json["addressLine2"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "city": city,
      "email": email,
      "phone": phone,
      "state": state,
      "country": country,
      "fullName": fullName,
      "postalCode": postalCode,
      "addressLine1": addressLine1,
      "addressLine2": addressLine2,
    };
  }
}
