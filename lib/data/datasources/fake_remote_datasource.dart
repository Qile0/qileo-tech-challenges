import 'dart:convert';

import '../../core/exceptions.dart';

/// Simule une API REST (Laravel) de billetterie : renvoie du JSON brut, comme le
/// ferait un client HTTP. Ne pas modifier ce fichier : il représente le contrat du backend.
///
/// Conventions de l'API :
/// - pagination 1-indexée (`page` >= 1) ;
/// - dates au format ISO-8601 UTC ;
/// - les montants des réservations sont exprimés en **centimes** (entiers).
class FakeRemoteDataSource {
  final Duration latency;
  FakeRemoteDataSource({this.latency = const Duration(milliseconds: 50)});

  static const _eventsJson = '''
[
  {"id": "e1", "title": "Jazz au Sunset", "venue": "Sunset Club", "price": 35, "remaining_seats": 120, "starts_at": "2027-03-14T20:00:00.000Z", "artists": ["Trio Nova", "Lisa M."]},
  {"id": "e2", "title": "Festival Riverside - Jour 1", "venue": "Parc des Berges", "price": 69.9, "remaining_seats": 0, "starts_at": "2027-06-26T14:00:00.000Z", "artists": ["Les Volts"]},
  {"id": "e3", "title": "Stand-up : soirée découverte", "price": 12.5, "remaining_seats": 3, "starts_at": "2027-02-05T19:30:00.000Z", "artists": []},
  {"id": "e4", "title": "Orchestre Symphonique", "venue": "Grand Auditorium", "price": 48, "remaining_seats": 800, "starts_at": "2027-04-02T20:30:00.000Z", "artists": ["Orchestre Symphonique"]}
]
''';

  Future<String> fetchEvents({required int page, required int limit}) async {
    await Future<void>.delayed(latency);
    if (page < 1 || limit < 1) {
      throw const ServerException('422 Unprocessable Entity: page/limit invalides');
    }
    final all = jsonDecode(_eventsJson) as List<dynamic>;
    final start = (page - 1) * limit;
    final slice = all.skip(start).take(limit).toList();
    return jsonEncode({
      'data': slice,
      'meta': {'current_page': page, 'per_page': limit, 'total': all.length},
    });
  }

  Future<String> fetchEvent(String id) async {
    await Future<void>.delayed(latency);
    final all = jsonDecode(_eventsJson) as List<dynamic>;
    final match = all.cast<Map<String, dynamic>>().where((e) => e['id'] == id);
    if (match.isEmpty) throw NotFoundException('Événement $id introuvable');
    return jsonEncode({'data': match.first});
  }

  /// [lines] : [{"event_id": "e1", "quantity": 2}, ...]
  Future<String> postBooking(List<Map<String, dynamic>> lines) async {
    await Future<void>.delayed(latency);
    final all = (jsonDecode(_eventsJson) as List<dynamic>).cast<Map<String, dynamic>>();
    var amountCents = 0;
    var tickets = 0;
    for (final line in lines) {
      final event = all.firstWhere((e) => e['id'] == line['event_id']);
      final qty = line['quantity'] as int;
      if (qty > (event['remaining_seats'] as int)) {
        throw ServerException('409 Conflict: plus assez de places pour ${event['id']}');
      }
      amountCents += ((event['price'] as num) * 100).round() * qty;
      tickets += qty;
    }
    return jsonEncode({
      'data': {
        'reference': 'BK-2026-0001',
        'amount_cents': amountCents,
        'ticket_count': tickets,
        'confirmed_at': '2026-12-21T10:00:00.000Z',
      },
    });
  }
}
