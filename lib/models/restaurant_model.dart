class Restaurant {
  final String id;
  final String name;
  final String imageUrl;
  final double lat;
  final double lng;
  final String deliveryFee;

  Restaurant({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.lat,
    required this.lng,
    required this.deliveryFee,
  });

  factory Restaurant.fromMap(Map<String, dynamic> map) {
    return Restaurant(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      lat: map['lat'] is double
          ? map['lat']
          : double.tryParse(map['lat']?.toString() ?? '0') ?? 0,
      lng: map['lng'] is double
          ? map['lng']
          : double.tryParse(map['lng']?.toString() ?? '0') ?? 0,
      /* deliveryTimeMin: map['deliveryTimeMin'] is int
          ? map['deliveryTimeMin']
          : int.tryParse(map['deliveryTimeMin']?.toString() ?? '0') ?? 0,
      */
      deliveryFee: map['deliveryFee'] ?? '',

    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'imageUrl': imageUrl,
    'lat': lat,
    'lng': lng,
    'deliveryFee': deliveryFee,
  };
}