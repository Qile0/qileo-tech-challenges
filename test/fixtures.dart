import 'package:ticketlite/domain/entities/event.dart';

final jazz = Event(
  id: 'e1',
  title: 'Jazz au Sunset',
  venue: 'Sunset Club',
  price: 35.0,
  remainingSeats: 120,
  startsAt: DateTime.utc(2027, 3, 14, 20),
  artists: const ['Trio Nova', 'Lisa M.'],
);

final festival = Event(
  id: 'e2',
  title: 'Festival Riverside - Jour 1',
  venue: 'Parc des Berges',
  price: 69.9,
  remainingSeats: 0,
  startsAt: DateTime.utc(2027, 6, 26, 14),
  artists: const ['Les Volts'],
);

final standUp = Event(
  id: 'e3',
  title: 'Stand-up : soirée découverte',
  venue: 'Lieu à confirmer',
  price: 12.5,
  remainingSeats: 3,
  startsAt: DateTime.utc(2027, 2, 5, 19, 30),
  artists: const [],
);

final orchestra = Event(
  id: 'e4',
  title: 'Orchestre Symphonique',
  venue: 'Grand Auditorium',
  price: 48.0,
  remainingSeats: 800,
  startsAt: DateTime.utc(2027, 4, 2, 20, 30),
  artists: const ['Orchestre Symphonique'],
);
