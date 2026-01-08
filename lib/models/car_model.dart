// Car Model
class Car {
  final String id;
  final String name;
  final String brand;
  final String model;
  final int year;
  final double pricePerDay;
  final String imageUrl;
  final bool isAvailable;
  final String locationId;
  final String location;
  final String transmission;
  final String fuelType;
  final int seats;
  final double rating;

  Car({
    required this.id,
    required this.name,
    required this.brand,
    required this.model,
    required this.year,
    required this.pricePerDay,
    required this.imageUrl,
    required this.isAvailable,
    required this.locationId,
    required this.location,
    required this.transmission,
    required this.fuelType,
    required this.seats,
    this.rating = 5.0,
  });

  // Create Car from JSON
  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      brand: json['brand'] ?? '',
      model: json['model'] ?? '',
      year: json['year'] ?? 2023,
      pricePerDay: (json['pricePerDay'] ?? 0).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      isAvailable: json['isAvailable'] ?? false,
      locationId: json['locationId'] ?? '',
      location: json['location'] ?? '',
      transmission: json['transmission'] ?? 'Automatic',
      fuelType: json['fuelType'] ?? 'Petrol',
      seats: json['seats'] ?? 5,
      rating: (json['rating'] ?? 5.0).toDouble(),
    );
  }

  // Convert Car to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'model': model,
      'year': year,
      'pricePerDay': pricePerDay,
      'imageUrl': imageUrl,
      'isAvailable': isAvailable,
      'locationId': locationId,
      'location': location,
      'transmission': transmission,
      'fuelType': fuelType,
      'seats': seats,
      'rating': rating,
    };
  }

  // Create a copy with updated fields
  Car copyWith({
    String? id,
    String? name,
    String? brand,
    String? model,
    int? year,
    double? pricePerDay,
    String? imageUrl,
    bool? isAvailable,
    String? locationId,
    String? location,
    String? transmission,
    String? fuelType,
    int? seats,
    double? rating,
  }) {
    return Car(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      imageUrl: imageUrl ?? this.imageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      locationId: locationId ?? this.locationId,
      location: location ?? this.location,
      transmission: transmission ?? this.transmission,
      fuelType: fuelType ?? this.fuelType,
      seats: seats ?? this.seats,
      rating: rating ?? this.rating,
    );
  }
}
