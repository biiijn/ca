import '../../models/user_model.dart';
import '../../models/car_model.dart';
import '../../models/location_model.dart';

// Mock Data Service - Provides hardcoded data for UI demonstration
class MockDataService {
  // Mock Users for login
  static final List<Map<String, dynamic>> _mockUsers = [
    {
      'id': '1',
      'name': 'Demo User',
      'email': 'demo@carrental.com',
      'password': 'demo123',
      'phone': '+1234567890',
    },
    {
      'id': '2',
      'name': 'Test User',
      'email': 'user@test.com',
      'password': 'password',
      'phone': '+0987654321',
    },
  ];

  // Mock Locations
  static final List<Location> _mockLocations = [
    Location(
      id: 'loc1',
      name: 'Downtown',
      address: '123 Main Street',
      city: 'New York',
      coordinates: '40.7128° N, 74.0060° W',
    ),
    Location(
      id: 'loc2',
      name: 'Airport',
      address: 'JFK International Airport',
      city: 'New York',
      coordinates: '40.6413° N, 73.7781° W',
    ),
    Location(
      id: 'loc3',
      name: 'Suburb North',
      address: '456 Park Avenue',
      city: 'Brooklyn',
      coordinates: '40.6782° N, 73.9442° W',
    ),
    Location(
      id: 'loc4',
      name: 'Suburb South',
      address: '789 Ocean Drive',
      city: 'Queens',
      coordinates: '40.7282° N, 73.7949° W',
    ),
  ];

  // Mock Cars
  static final List<Car> _mockCars = [
    Car(
      id: '1',
      name: 'Tesla Model S',
      brand: 'Tesla',
      model: 'Model S',
      year: 2023,
      pricePerDay: 1700,
      imageUrl: 'assets/images/tesla_model_s.png',
      isAvailable: true,
      locationId: 'loc1',
      location: 'Chicago, USA',
      transmission: 'Automatic',
      fuelType: 'Electric',
      seats: 5,
      rating: 5.0,
    ),
    Car(
      id: '2',
      name: 'Ferrari LaFerrari',
      brand: 'Ferrari',
      model: 'LaFerrari',
      year: 2023,
      pricePerDay: 3140,
      imageUrl: 'assets/images/ferrari_laferrari_red_1767891441133.png',
      isAvailable: true,
      locationId: 'loc2',
      location: 'Washington DC',
      transmission: 'Automatic',
      fuelType: 'Petrol',
      seats: 2,
      rating: 5.0,
    ),
    Car(
      id: '3',
      name: 'Lamborghini Aventador',
      brand: 'Lamborghini',
      model: 'Aventador',
      year: 2023,
      pricePerDay: 1700,
      imageUrl: 'assets/images/car_placeholder.png',
      isAvailable: true,
      locationId: 'loc1',
      location: 'Washington DC',
      transmission: 'Automatic',
      fuelType: 'Petrol',
      seats: 2,
      rating: 5.0,
    ),
    Car(
      id: '4',
      name: 'BMW GT53 M2',
      brand: 'BMW',
      model: 'GT53 M2',
      year: 2023,
      pricePerDay: 1340,
      imageUrl: 'assets/images/bmw_m2_1767891473245.png',
      isAvailable: true,
      locationId: 'loc3',
      location: 'New York, USA',
      transmission: 'Automatic',
      fuelType: 'Petrol',
      seats: 5,
      rating: 5.0,
    ),
    Car(
      id: '5',
      name: 'Ferrari LaFerrari',
      brand: 'Ferrari',
      model: 'LaFerrari',
      year: 2023,
      pricePerDay: 3120,
      imageUrl: 'assets/images/ferrari_laferrari_silver_1767891574211.png',
      isAvailable: true,
      locationId: 'loc4',
      location: 'Berlin, Germany',
      transmission: 'Automatic',
      fuelType: 'Petrol',
      seats: 2,
      rating: 4.9,
    ),
    Car(
      id: '6',
      name: 'Porsche 911',
      brand: 'Porsche',
      model: '911',
      year: 2023,
      pricePerDay: 1999,
      imageUrl: 'assets/images/porsche_911_black_1767891606240.png',
      isAvailable: true,
      locationId: 'loc2',
      location: 'Los Angeles, USA',
      transmission: 'Automatic',
      fuelType: 'Petrol',
      seats: 2,
      rating: 4.8,
    ),
    Car(
      id: '7',
      name: 'Porsche 911',
      brand: 'Porsche',
      model: '911',
      year: 2023,
      pricePerDay: 199.99,
      imageUrl: 'assets/images/porsche_911_silver_1767891588545.png',
      isAvailable: true,
      locationId: 'loc1',
      location: 'Downtown',
      transmission: 'Automatic',
      fuelType: 'Petrol',
      seats: 2,
      rating: 4.7,
    ),
    Car(
      id: '8',
      name: 'Range Rover Sport',
      brand: 'Land Rover',
      model: 'Range Rover Sport',
      year: 2023,
      pricePerDay: 149.99,
      imageUrl: 'assets/images/range_rover_sport_1767891621896.png',
      isAvailable: false,
      locationId: 'loc3',
      location: 'Suburb North',
      transmission: 'Automatic',
      fuelType: 'Diesel',
      seats: 7,
      rating: 4.6,
    ),
    Car(
      id: '9',
      name: 'Ford Mustang',
      brand: 'Ford',
      model: 'Mustang',
      year: 2023,
      pricePerDay: 99.99,
      imageUrl: 'assets/images/ford_mustang_1767891639150.png',
      isAvailable: true,
      locationId: 'loc4',
      location: 'Suburb South',
      transmission: 'Manual',
      fuelType: 'Petrol',
      seats: 4,
      rating: 4.8,
    ),
    Car(
      id: '10',
      name: 'Chevrolet Corvette',
      brand: 'Chevrolet',
      model: 'Corvette',
      year: 2023,
      pricePerDay: 179.99,
      imageUrl: 'assets/images/chevrolet_corvette_1767891658314.png',
      isAvailable: true,
      locationId: 'loc2',
      location: 'Airport',
      transmission: 'Automatic',
      fuelType: 'Petrol',
      seats: 2,
      rating: 4.9,
    ),
  ];

  // Validate user credentials
  static Future<User?> validateLogin(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    final userMap = _mockUsers.firstWhere(
      (user) => user['email'] == email && user['password'] == password,
      orElse: () => {},
    );
    if (userMap.isEmpty) return null;
    return User(
      id: userMap['id'],
      name: userMap['name'],
      email: userMap['email'],
      phone: userMap['phone'],
      token:
          'mock_token_${userMap['id']}_${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  static Future<List<Car>> getCars() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return List.from(_mockCars);
  }

  static Future<List<Car>> getCarsByLocation(String locationId) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _mockCars.where((car) => car.locationId == locationId).toList();
  }

  static Future<List<Car>> getAvailableCars() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _mockCars.where((car) => car.isAvailable).toList();
  }

  static Future<Car?> getCarById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      return _mockCars.firstWhere((car) => car.id == id);
    } catch (e) {
      return null;
    }
  }

  static Future<List<Location>> getLocations() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_mockLocations);
  }

  static Future<Location?> getLocationById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _mockLocations.firstWhere((loc) => loc.id == id);
    } catch (e) {
      return null;
    }
  }

  // Update car availability status
  static Future<bool> updateCarAvailability(
    String carId,
    bool isAvailable,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      final index = _mockCars.indexWhere((car) => car.id == carId);
      if (index != -1) {
        _mockCars[index] = _mockCars[index].copyWith(isAvailable: isAvailable);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
