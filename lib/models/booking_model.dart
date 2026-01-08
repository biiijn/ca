import 'car_model.dart';

// Booking Model
class Booking {
  final String id;
  final String carId;
  final String userId;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;
  final String status; // pending, confirmed, completed, cancelled
  final String pickupLocation;
  final Car? car;

  Booking({
    required this.id,
    required this.carId,
    required this.userId,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    required this.status,
    required this.pickupLocation,
    this.car,
  });

  // Calculate number of days
  int get totalDays {
    return endDate.difference(startDate).inDays + 1;
  }

  // Create Booking from JSON
  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] ?? '',
      carId: json['carId'] ?? '',
      userId: json['userId'] ?? '',
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      pickupLocation: json['pickupLocation'] ?? '',
      car: json['car'] != null ? Car.fromJson(json['car']) : null,
    );
  }

  // Convert Booking to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'carId': carId,
      'userId': userId,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'totalPrice': totalPrice,
      'status': status,
      'pickupLocation': pickupLocation,
      'car': car?.toJson(),
    };
  }

  // Create a copy with updated fields
  Booking copyWith({
    String? id,
    String? carId,
    String? userId,
    DateTime? startDate,
    DateTime? endDate,
    double? totalPrice,
    String? status,
    String? pickupLocation,
    Car? car,
  }) {
    return Booking(
      id: id ?? this.id,
      carId: carId ?? this.carId,
      userId: userId ?? this.userId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      car: car ?? this.car,
    );
  }
}
