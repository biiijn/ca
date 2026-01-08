import '../models/booking_model.dart';
import '../models/car_model.dart';

// Booking Repository (In-Memory Storage for Demo)
class BookingRepository {
  final List<Booking> _bookings = [];
  int _bookingIdCounter = 1;

  Future<Booking> createBooking({
    required String carId,
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
    required double totalPrice,
    required String pickupLocation,
    Car? car,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final booking = Booking(
      id: 'BK${_bookingIdCounter.toString().padLeft(4, '0')}',
      carId: carId,
      userId: userId,
      startDate: startDate,
      endDate: endDate,
      totalPrice: totalPrice,
      status: 'confirmed',
      pickupLocation: pickupLocation,
      car: car,
    );
    _bookings.add(booking);
    _bookingIdCounter++;
    return booking;
  }

  Future<List<Booking>> getBookings(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _bookings.where((booking) => booking.userId == userId).toList();
  }

  Future<Booking?> getBookingById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _bookings.firstWhere((booking) => booking.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<bool> cancelBooking(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _bookings.indexWhere((booking) => booking.id == id);
    if (index != -1) {
      _bookings[index] = _bookings[index].copyWith(status: 'cancelled');
      return true;
    }
    return false;
  }

  Future<List<Booking>> getAllBookings() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_bookings);
  }
}
