import '../../core/failures.dart';
import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/basket_line.dart';
import '../entities/booking.dart';
import '../repositories/basket_repository.dart';
import '../repositories/booking_repository.dart';

final class ConfirmBookingParams {
  final List<BasketLine> lines;
  const ConfirmBookingParams({required this.lines});
}

class ConfirmBooking implements UseCase<Booking, ConfirmBookingParams> {
  final BookingRepository bookingRepository;
  final BasketRepository basketRepository;
  const ConfirmBooking(this.bookingRepository, this.basketRepository);

  @override
  Future<Result<Booking>> call(ConfirmBookingParams params) async {
    if (params.lines.isEmpty) return const Err(EmptyBasketFailure());

    final result = await bookingRepository.confirm(params.lines);
    if (result is Success<Booking>) await basketRepository.clear();
    return result;
  }
}
