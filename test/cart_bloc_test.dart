import 'package:bongocart/feature/cart/presentation/bloc/cart_bloc.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartBloc', () {
    ProductEntity makeProduct(String id) {
      return ProductEntity(
        id: id,
        productName: 'Test Product',
        price: 50,
        oldPrice: 60,
        brand: 'Brand',
        description: 'A nice product',
        imageUrl: 'https://example.com/image.png',
        imageThree: 'https://example.com/image-3.png',
        category: 'Accessories',
        ratings: 4.8,
        sales: 10,
        availableQuantity: 100,
        size: const ['S', 'M', 'L'],
        averageRating: 4.8,
        ratingsQuantity: 120,
        v: 1,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    }

    test('adds a product and preserves total quantity', () async {
      final bloc = CartBloc();
      final product = makeProduct('prod-1');

      bloc.add(AddToCartEvent(product: product, quantity: 2));

      final state = await bloc.stream.first;

      expect(state, isA<CartLoaded>());
      final cartState = state as AddCartState;
      expect(cartState.items, hasLength(1));
      expect(cartState.items.first.product.id, product.id);
      expect(cartState.items.first.quantity, 2);
      expect(cartState.totalItemCount, 2);
      expect(cartState.subtotal, 100);
    });

    test('updates item quantity and clears cart', () async {
      final bloc = CartBloc();
      final product = makeProduct('prod-2');

      bloc.add(AddToCartEvent(product: product, quantity: 1));
      bloc.add(UpdateCartQuantityEvent(productId: product.id, quantity: 4));
      bloc.add(ClearCartEvent());

      final states = await bloc.stream.take(3).toList();

      expect(states.last, isA<CartLoaded>());
      final loaded = states.last as AddCartState;
      expect(loaded.items, isEmpty);
      expect(loaded.totalItemCount, 0);
      expect(loaded.subtotal, 0);
    });
  });
}
