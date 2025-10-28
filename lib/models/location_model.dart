class UserLocation {
  final double latitude;
  final double longitude;
  final String address;

  UserLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  Map<String, dynamic> toMap() => {
    'latitude': latitude,
    'longitude': longitude,
    'address': address,
  };

  factory UserLocation.fromMap(Map<String, dynamic> map) {
    return UserLocation(
      latitude: map['latitude'] is double
          ? map['latitude']
          : double.tryParse(map['latitude'].toString()) ?? 0.0,
      longitude: map['longitude'] is double
          ? map['longitude']
          : double.tryParse(map['longitude'].toString()) ?? 0.0,
      address: map['address'] ?? '',
    );
  }
}
