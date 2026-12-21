import 'dart:convert';

import '../../core/exceptions.dart';
import '../../core/failures.dart';
import '../../core/result.dart';
import '../../domain/entities/event.dart';
import '../../domain/repositories/event_repository.dart';
import '../datasources/fake_remote_datasource.dart';
import '../models/event_model.dart';

class EventRepositoryImpl implements EventRepository {
  final FakeRemoteDataSource remote;
  const EventRepositoryImpl(this.remote);

  @override
  Future<Result<List<Event>>> getEvents({required int page, required int limit}) async {
    final raw = await remote.fetchEvents(page: page, limit: limit);
    final body = jsonDecode(raw) as Map<String, dynamic>;
    return Success((body['data'] as List<dynamic>)
        .map((e) => EventModel.fromJson(e as Map<String, dynamic>).toEntity())
        .toList());
  }

  @override
  Future<Result<Event>> getEventById(String id) async {
    try {
      final raw = await remote.fetchEvent(id);
      final body = jsonDecode(raw) as Map<String, dynamic>;
      return Success(EventModel.fromJson(body['data'] as Map<String, dynamic>).toEntity());
    } on NotFoundException catch (e) {
      return Err(NotFoundFailure(e.message));
    } on ServerException catch (e) {
      return Err(ServerFailure(e.message));
    }
  }
}
