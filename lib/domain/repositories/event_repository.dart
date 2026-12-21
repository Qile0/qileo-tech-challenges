import '../../core/result.dart';
import '../entities/event.dart';

abstract interface class EventRepository {
  Future<Result<List<Event>>> getEvents({required int page, required int limit});

  Future<Result<Event>> getEventById(String id);
}
