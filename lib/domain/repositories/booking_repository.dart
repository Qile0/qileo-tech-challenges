import '../../core/result.dart';
import '../entities/basket_line.dart';
import '../entities/booking.dart';

abstract interface class BookingRepository {
  Future<Result<Booking>> confirm(List<BasketLine> lines);
}
