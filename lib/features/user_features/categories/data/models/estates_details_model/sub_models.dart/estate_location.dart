class EstateLocation {
  final double? lat;
  final double? lng;
  final String? address;

  EstateLocation({
    this.lat,
    this.lng,
    this.address,
  });

  factory EstateLocation.fromJson(Map<String, dynamic> json) {
    return EstateLocation(
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      address: json['address'],
    );
  }
}
