import 'package:flutter/foundation.dart';
import '../models/car_model.dart';
import '../repositories/car_repository.dart';

// Car Provider
class CarProvider extends ChangeNotifier {
  final CarRepository _repository = CarRepository();

  List<Car> _cars = [];
  List<Car> _filteredCars = [];
  String? _selectedLocationId;
  bool _showAvailableOnly = false;
  bool _isLoading = false;
  String? _error;

  List<Car> get cars => _cars;
  List<Car> get filteredCars => _filteredCars;
  String? get selectedLocationId => _selectedLocationId;
  bool get showAvailableOnly => _showAvailableOnly;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchCars() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _cars = await _repository.getCars();
      _applyFilters();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void filterByLocation(String? locationId) {
    _selectedLocationId = locationId;
    _applyFilters();
    notifyListeners();
  }

  void toggleAvailabilityFilter(bool availableOnly) {
    _showAvailableOnly = availableOnly;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredCars = List.from(_cars);

    if (_selectedLocationId != null && _selectedLocationId!.isNotEmpty) {
      _filteredCars = _repository.filterByLocation(
        _filteredCars,
        _selectedLocationId,
      );
    }

    if (_showAvailableOnly) {
      _filteredCars = _repository.filterByAvailability(_filteredCars, true);
    }
  }

  void clearFilters() {
    _selectedLocationId = null;
    _showAvailableOnly = false;
    _applyFilters();
    notifyListeners();
  }

  Future<Car?> getCarById(String id) async {
    try {
      return await _repository.getCarById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  Future<bool> updateCarAvailability(String carId, bool isAvailable) async {
    try {
      final success = await _repository.updateCarAvailability(
        carId,
        isAvailable,
      );
      if (success) {
        // Update the car in the local list
        final carIndex = _cars.indexWhere((car) => car.id == carId);
        if (carIndex != -1) {
          _cars[carIndex] = _cars[carIndex].copyWith(isAvailable: isAvailable);
        }

        // Reapply filters to update filtered list
        _applyFilters();
        notifyListeners();
      }
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }
}
