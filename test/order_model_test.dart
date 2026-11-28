import 'package:bongocart/feature/order/data/models/cart_model.dart';
import 'package:bongocart/feature/order/data/models/order_model.dart';
import 'package:bongocart/feature/order/data/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('serializes only the user and cart fields required for payment', () {
    final order = OrderModel(
      userModel: const UserModel(
        id: 'user-1',
        firstName: 'Sakib',
        lastName: 'Khan',
        email: 'sakib@example.com',
        phone: 1812111111,
        address: 'Mirpur',
        city: 'Dhaka',
      ),
      cartModel: const [
        CartModel(
          id: 'product-1',
          productName: 'Puffer Vest',
          imageUrl: 'https://example.com/puffer-vest.jpg',
          price: 23.76,
          sales: 409,
          availableQuantity: 47,
          quantity: 2,
        ),
      ],
    );

    expect(order.toJson(), {
      'user': {
        '_id': 'user-1',
        'firstName': 'Sakib',
        'lastName': 'Khan',
        'email': 'sakib@example.com',
        'phone': 1812111111,
        'address': 'Mirpur',
        'city': 'Dhaka',
      },
      'cartProducts': [
        {
          '_id': 'product-1',
          'productName': 'Puffer Vest',
          'imageUrl': 'https://example.com/puffer-vest.jpg',
          'price': 23.76,
          'sales': 409,
          'availableQuantity': 47,
          'quantity': 2,
        },
      ],
    });
  });
}
