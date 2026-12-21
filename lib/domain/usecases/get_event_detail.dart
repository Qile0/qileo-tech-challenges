import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/event.dart';
import '../repositories/event_repository.dart';

final class GetEventDetailParams {
  final String id;
  const GetEventDetailParams({required this.id});
}

class GetEventDetail implements UseCase<Event, GetEventDetailParams> {
  final EventRepository repository;
  const GetEventDetail(this.repository);

  @override
  Future<Result<Event>> call(GetEventDetailParams params) => repository.getEventById(params.id);
}
