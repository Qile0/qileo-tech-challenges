import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/event.dart';
import '../repositories/event_repository.dart';

final class GetEventsParams {
  final int page;
  final int limit;
  const GetEventsParams({this.page = 1, this.limit = 10});
}

class GetEvents implements UseCase<List<Event>, GetEventsParams> {
  final EventRepository repository;
  const GetEvents(this.repository);

  @override
  Future<Result<List<Event>>> call(GetEventsParams params) =>
      repository.getEvents(page: params.page, limit: params.limit);
}
