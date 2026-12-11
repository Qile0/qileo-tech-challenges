import 'package:shoplite/domain/entities/product.dart';

const keyboard = Product(
  id: 'p1',
  name: 'Clavier mécanique',
  description: 'Switches bruns, layout AZERTY',
  price: 25.0,
  stock: 5,
  tags: ['informatique', 'périphérique'],
);

const mouse = Product(
  id: 'p2',
  name: 'Souris sans fil',
  description: 'Capteur 16000 DPI',
  price: 19.99,
  stock: 0,
  tags: ['informatique'],
);

const mousePad = Product(
  id: 'p3',
  name: 'Tapis de souris XL',
  description: '',
  price: 8.5,
  stock: 42,
  tags: [],
);

const screen = Product(
  id: 'p4',
  name: 'Écran 27 pouces',
  description: 'IPS 144 Hz',
  price: 120.0,
  stock: 2,
  tags: ['informatique', 'écran'],
);
