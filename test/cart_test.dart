import 'package:coffee_chernik/cart.dart';
import 'package:coffee_chernik/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Cart', () {
    test('об’єднує однаковий товар в одну позицію та рахує суму', () {
      final localCart = Cart();

      localCart.add(products.first, 2);
      localCart.add(products.first, 1);

      expect(localCart.items, hasLength(1));
      expect(localCart.count, 3);
      expect(localCart.total, products.first.price * 3);
    });

    test('видаляє позицію', () {
      final localCart = Cart();
      localCart.add(products.first, 1);
      localCart.remove(localCart.items.single);

      expect(localCart.items, isEmpty);
      expect(localCart.total, 0);
    });
  });
}
