import '../../core/exceptions.dart';

/// Simule le backend Laravel. C'est le contrat de l'API : ne pas modifier.
class FakeDeliveryApi {
  FakeDeliveryApi({this.serverDown = false});

  /// Si `true`, tous les appels lèvent une [ServerException].
  bool serverDown;

  /// Nombre d'appels reçus par [patchStatus].
  int patchCalls = 0;

  final List<Map<String, dynamic>> _rows = [
    {
      'id': 'd1',
      'recipient': 'Alice Martin',
      'city': 'Paris',
      'status': 'pending'
    },
    {
      'id': 'd2',
      'recipient': 'Karim Benali',
      'city': 'Pau',
      'status': 'in_progress'
    },
    {
      'id': 'd3',
      'recipient': 'Julie Petit',
      'city': 'Lyon',
      'status': 'delivered'
    },
    {
      'id': 'd4',
      'recipient': 'Hugo Leroy',
      'city': 'Paris',
      'status': 'pending'
    },
  ];

  /// GET /deliveries
  Future<List<Map<String, dynamic>>> fetchDeliveries() async {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    _checkServer();
    return [
      for (final row in _rows) {...row}
    ];
  }

  /// GET /deliveries?city={query}
  ///
  /// Une recherche courte parcourt plus de données : elle est plus lente.
  Future<List<Map<String, dynamic>>> searchDeliveries(String query) async {
    final latency = query.length < 3 ? 120 : 20;
    await Future<void>.delayed(Duration(milliseconds: latency));
    _checkServer();
    return [
      for (final row in _rows)
        if ((row['city'] as String)
            .toLowerCase()
            .startsWith(query.toLowerCase()))
          {...row},
    ];
  }

  /// PATCH /deliveries/{id}  body: {"status": "..."}
  ///
  /// Renvoie la livraison à jour. Lève une [NotFoundException] si l'id est
  /// inconnu. Le backend ne contrôle pas l'ordre des statuts.
  Future<Map<String, dynamic>> patchStatus(String id, String status) async {
    patchCalls++;
    await Future<void>.delayed(const Duration(milliseconds: 10));
    _checkServer();
    for (final row in _rows) {
      if (row['id'] == id) {
        row['status'] = status;
        return {...row};
      }
    }
    throw NotFoundException('Livraison $id introuvable');
  }

  void _checkServer() {
    if (serverDown) throw const ServerException('Serveur indisponible');
  }
}
