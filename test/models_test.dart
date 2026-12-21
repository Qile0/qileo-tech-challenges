import 'package:test/test.dart';
import 'package:ticketlite/data/models/booking_model.dart';
import 'package:ticketlite/data/models/event_model.dart';

Map<String, dynamic> _eventJson({Object? price = 35, bool withVenue = true}) => {
      'id': 'e1',
      'title': 'Jazz au Sunset',
      if (withVenue) 'venue': 'Sunset Club',
      'price': price,
      'remaining_seats': 120,
      'starts_at': '2027-03-14T20:00:00.000Z',
      'artists': <dynamic>['Trio Nova', 'Lisa M.'],
    };

void main() {
  group('EventModel.fromJson', () {
    test('accepte un prix entier venant de l\'API', () {
      expect(EventModel.fromJson(_eventJson(price: 35)).price, 35.0);
    });

    test('accepte un prix décimal venant de l\'API', () {
      expect(EventModel.fromJson(_eventJson(price: 69.9)).price, 69.9);
    });

    test('parse la liste des artistes', () {
      expect(EventModel.fromJson(_eventJson()).artists, ['Trio Nova', 'Lisa M.']);
    });

    test('lieu absent -> "Lieu à confirmer"', () {
      expect(EventModel.fromJson(_eventJson(withVenue: false)).venue, 'Lieu à confirmer');
    });

    test('parse la date de début en UTC', () {
      expect(EventModel.fromJson(_eventJson()).startsAt, DateTime.utc(2027, 3, 14, 20));
    });
  });

  group('BookingModel.fromJson', () {
    final json = {
      'reference': 'BK-2026-0001',
      'amount_cents': 8250,
      'ticket_count': 3,
      'confirmed_at': '2026-12-21T10:00:00.000Z',
    };

    test('convertit le montant en centimes en euros', () {
      expect(BookingModel.fromJson(json).amount, 82.5);
    });

    test('parse la date de confirmation', () {
      expect(BookingModel.fromJson(json).confirmedAt, DateTime.utc(2026, 12, 21, 10));
    });
  });
}
