class EstateDetails {
  final int? area;
  final int? rooms;
  final bool? elevator;
  final int? bathrooms;
  final int? floorNumber;
  final int? apartmentsPerFloor;

  EstateDetails({
    this.area,
    this.rooms,
    this.elevator,
    this.bathrooms,
    this.floorNumber,
    this.apartmentsPerFloor,
  });

  factory EstateDetails.fromJson(Map<String, dynamic> json) {
    return EstateDetails(
      area: json['area'],
      rooms: json['rooms'],
      elevator: json['elevator'],
      bathrooms: json['bathrooms'],
      floorNumber: json['floorNumber'],
      apartmentsPerFloor: json['apartmentsPerFloor'],
    );
  }


  Map<String, dynamic> toMap() {
    return {
      "area": area,
      "rooms": rooms,
      "elevator": elevator,
      "bathrooms": bathrooms,
      "floorNumber": floorNumber,
      "apartmentsPerFloor": apartmentsPerFloor,
    };
  }
}
