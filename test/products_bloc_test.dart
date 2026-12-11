import 'package:bloc_test/bloc_test.dart';
import 'package:shoplite/injection.dart';
import 'package:shoplite/presentation/products/products_bloc.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

void main() {
  late Injection di;

  setUp(() => di = Injection(latency: Duration.zero));

  group('ProductsBloc', () {
    test('état initial', () {
      expect(di.productsBloc().state, const ProductsInitial());
    });

    blocTest<ProductsBloc, ProductsState>(
      'ProductsRequested -> [Loading, Loaded] avec les 4 produits',
      build: () => di.productsBloc(),
      act: (bloc) => bloc.add(const ProductsRequested()),
      expect: () => [
        const ProductsLoading(),
        const ProductsLoaded([keyboard, mouse, mousePad, screen]),
      ],
    );

    blocTest<ProductsBloc, ProductsState>(
      'pagination : page 2, limit 3 -> uniquement le 4e produit',
      build: () => di.productsBloc(),
      act: (bloc) => bloc.add(const ProductsRequested(page: 2, limit: 3)),
      expect: () => [
        const ProductsLoading(),
        const ProductsLoaded([screen]),
      ],
    );

    blocTest<ProductsBloc, ProductsState>(
      'erreur serveur -> [Loading, Error]',
      build: () => di.productsBloc(),
      act: (bloc) => bloc.add(const ProductsRequested(page: 0)),
      expect: () => [
        const ProductsLoading(),
        isA<ProductsError>(),
      ],
    );

    blocTest<ProductsBloc, ProductsState>(
      'ProductDetailRequested -> [Loading, DetailLoaded]',
      build: () => di.productsBloc(),
      act: (bloc) => bloc.add(const ProductDetailRequested('p4')),
      expect: () => [
        const ProductsLoading(),
        const ProductDetailLoaded(screen),
      ],
    );

    blocTest<ProductsBloc, ProductsState>(
      'ProductDetailRequested sur un id inconnu -> [Loading, Error]',
      build: () => di.productsBloc(),
      act: (bloc) => bloc.add(const ProductDetailRequested('nope')),
      expect: () => [
        const ProductsLoading(),
        const ProductsError('Produit nope introuvable'),
      ],
    );
  });
}
