class AddressModel {
  final String id;
  final String label;
  final String streetAddress;
  final String district;
  final String city;
  final String? apartmentDetails;
  final String? note;
  final double latitude;
  final double longitude;
  final bool isDefault;

  const AddressModel({
    required this.id,
    required this.label,
    required this.streetAddress,
    required this.district,
    required this.city,
    this.apartmentDetails,
    this.note,
    this.latitude = 11.5564,
    this.longitude = 104.9282,
    this.isDefault = false,
  });

  String get fullAddress {
    final detailsPart =
        (apartmentDetails != null && apartmentDetails!.trim().isNotEmpty)
        ? '$apartmentDetails, '
        : '';
    return '$label · $detailsPart$streetAddress, $district, $city';
  }

  AddressModel copyWith({
    String? id,
    String? label,
    String? streetAddress,
    String? district,
    String? city,
    String? apartmentDetails,
    String? note,
    double? latitude,
    double? longitude,
    bool? isDefault,
  }) {
    return AddressModel(
      id: id ?? this.id,
      label: label ?? this.label,
      streetAddress: streetAddress ?? this.streetAddress,
      district: district ?? this.district,
      city: city ?? this.city,
      apartmentDetails: apartmentDetails ?? this.apartmentDetails,
      note: note ?? this.note,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
