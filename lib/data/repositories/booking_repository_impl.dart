import 'dart:convert';

import '../../core/exceptions.dart';
import '../../core/failures.dart';
import '../../core/result.dart';
import '../../domain/entities/basket_line.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/fake_remote_datasource.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  final FakeRemoteDataSource remote;
  const BookingRepositoryImpl(this.remote);

  @override
  Future<Result<Booking>> confirmBooking(List<BasketLine> lines) async {
    try {
      final raw = await remote.postBooking([
        for (final line in lines) {'event_id': line.event.id, 'quantity': line.quantity},
      ]);
      final body = jsonDecode(raw) as Map<String, dynamic>;
      return Success(BookingModel.fromJson(body['data'] as Map<String, dynamic>).toEntity());
    } on ServerException catch (e) {
      return Err(ServerFailure(e.message));
    }
  }
}
