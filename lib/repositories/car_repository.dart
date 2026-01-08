import '../models/car_model.dart';
import '../core/services/mock_data_service.dart';

// Car Repository
class CarRepository {
  Future<List<Car>> getCars() async {
    try {
      return await MockDataService.getCars();
    } catch (e) {
      throw Exception('Failed to load cars: ${e.toString()}');
    }
  }

  Future<List<Car>> getCarsByLocation(String locationId) async {
    try {
      return await MockDataService.getCarsByLocation(locationId);
    } catch (e) {
      throw Exception('Failed to load cars by location: ${e.toString()}');
    }
  }

  Future<List<Car>> getAvailableCars() async {
    try {
      return await MockDataService.getAvailableCars();
    } catch (e) {
      throw Exception('Failed to load available cars: ${e.toString()}');
    }
  }

  Future<Car?> getCarById(String id) async {
    try {
      return await MockDataService.getCarById(id);
    } catch (e) {
      throw Exception('Failed to load car: ${e.toString()}');
    }
  }

  List<Car> filterByAvailability(List<Car> cars, bool availableOnly) {
    if (!availableOnly) return cars;
    return cars.where((car) => car.isAvailable).toList();
  }

  List<Car> filterByLocation(List<Car> cars, String? locationId) {
    if (locationId == null || locationId.isEmpty) return cars;
    return cars.where((car) => car.locationId == locationId).toList();
  }

  Future<bool> updateCarAvailability(String carId, bool isAvailable) async {
    try {
      return await MockDataService.updateCarAvailability(carId, isAvailable);
    } catch (e) {
      throw Exception('Failed to update car availability: ${e.toString()}');
    }
  }
}
