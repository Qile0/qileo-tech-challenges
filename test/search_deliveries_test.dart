import 'package:colistrack/data/datasources/fake_delivery_api.dart';
import 'package:colistrack/injection.dart';
import 'package:colistrack/presentation/deliveries/deliveries_event.dart';
import 'package:colistrack/presentation/deliveries/deliveries_state.dart';
import 'package:test/test.dart';

void main() {
  Future<List<String>> citiesAfter(List<String> queries) async {
    final bloc = buildDeliveriesBloc(FakeDeliveryApi());
    for (final query in queries) {
      bloc.add(DeliveriesSearched(query));
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final state = bloc.state;
    await bloc.close();
    return [
      for (final delivery in (state as DeliveriesLoaded).deliveries)
        delivery.city,
    ];
  }

  test('une recherche simple affiche les villes correspondantes', () async {
    expect(await citiesAfter(['pa']), ['Paris', 'Pau', 'Paris']);
  });

  test('« pa » puis « paris » affiche les livraisons de Paris', () async {
    expect(await citiesAfter(['pa', 'paris']), ['Paris', 'Paris']);
  });
}
