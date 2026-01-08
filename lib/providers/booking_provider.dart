import 'package:flutter/foundation.dart';
import '../models/booking_model.dart';
import '../models/car_model.dart';
import '../repositories/booking_repository.dart';

// Booking Provider
class BookingProvider extends ChangeNotifier {
  final BookingRepository _repository = BookingRepository();

  List<Booking> _bookings = [];
  Booking? _currentBooking;
  Car? _selectedCar;
  DateTime? _startDate;
  DateTime? _endDate;
  String? _pickupLocation;
  bool _isLoading = false;
  String? _error;

  List<Booking> get bookings => _bookings;
  Booking? get currentBooking => _currentBooking;
  Car? get selectedCar => _selectedCar;
  DateTime? get startDate => _startDate;
  DateTime? get endDate => _endDate;
  String? get pickupLocation => _pickupLocation;
  bool get isLoading => _isLoading;
  String? get error => _error;

  double? get totalPrice {
    if (_selectedCar == null || _startDate == null || _endDate == null) {
      return null;
    }
    final days = _endDate!.difference(_startDate!).inDays + 1;
    return _selectedCar!.pricePerDay * days;
  }

  int? get totalDays {
    if (_startDate == null || _endDate == null) return null;
    return _endDate!.difference(_startDate!).inDays + 1;
  }

  void selectCar(Car car) {
    _selectedCar = car;
    _pickupLocation = car.location;
    notifyListeners();
  }

  void setBookingDates(DateTime start, DateTime end) {
    _startDate = start;
    _endDate = end;
    notifyListeners();
  }

  void setPickupLocation(String location) {
    _pickupLocation = location;
    notifyListeners();
  }

  Future<bool> createBooking(String userId) async {
    if (_selectedCar == null ||
        _startDate == null ||
        _endDate == null ||
        _pickupLocation == null) {
      _error = 'Please complete all booking details';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final booking = await _repository.createBooking(
        carId: _selectedCar!.id,
        userId: userId,
        startDate: _startDate!,
        endDate: _endDate!,
        totalPrice: totalPrice!,
        pickupLocation: _pickupLocation!,
        car: _selectedCar,
      );

      _currentBooking = booking;
      _bookings.add(booking);

      _selectedCar = null;
      _startDate = null;
      _endDate = null;
      _pickupLocation = null;

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> fetchBookings(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _bookings = await _repository.getBookings(userId);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> cancelBooking(String bookingId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final success = await _repository.cancelBooking(bookingId);

      if (success) {
        final index = _bookings.indexWhere((b) => b.id == bookingId);
        if (index != -1) {
          _bookings[index] = _bookings[index].copyWith(status: 'cancelled');
        }
      }

      _isLoading = false;
      notifyListeners();
      return success;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearCurrentBooking() {
    _currentBooking = null;
    _selectedCar = null;
    _startDate = null;
    _endDate = null;
    _pickupLocation = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
