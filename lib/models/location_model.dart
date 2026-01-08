// Location Model
class Location {
  final String id;
  final String name;
  final String address;
  final String city;
  final String coordinates;

  Location({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.coordinates,
  });

  // Create Location from JSON
  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      coordinates: json['coordinates'] ?? '',
    );
  }

  // Convert Location to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'city': city,
      'coordinates': coordinates,
    };
  }
}
