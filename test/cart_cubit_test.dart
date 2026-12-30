import 'package:flutter_test/flutter_test.dart';
import 'package:sufra_app/features/cart/presentation/cubit/cart/cart_cubit.dart';
import 'package:sufra_app/features/products/domain/entities/product_entity.dart';
import 'package:sufra_app/features/products/domain/entities/product_option_entity.dart';

void main() {
  late CartCubit cartCubit;

  const product = ProductEntity(
    id: 'product_1',
    name: 'Burger',
    description: 'Test product',
    price: 25.0,
    image: '',
    categoryId: 'category_1',
    rating: 4.5,
    reviews: 10,
    isPopular: true,
    isFeatured: false,
    isAvailable: true,
  );

  const largeOption = ProductOptionEntity(name: 'Large', additionalPrice: 5.0);

  setUp(() {
    cartCubit = CartCubit();
  });

  tearDown(() async {
    await cartCubit.close();
  });

  group('CartCubit Tests', () {
    test('Cart starts empty', () {
      expect(cartCubit.state.isEmpty, isTrue);
      expect(cartCubit.state.totalQuantity, 0);
      expect(cartCubit.state.subtotal, 0.0);
    });

    test('Adds a product to the cart', () {
      cartCubit.addProduct(product);

      expect(cartCubit.state.items.length, 1);
      expect(cartCubit.state.totalQuantity, 1);
      expect(cartCubit.state.subtotal, 25.0);
    });

    test('Combines identical products', () {
      cartCubit.addProduct(product);
      cartCubit.addProduct(product, quantity: 2);

      expect(cartCubit.state.items.length, 1);
      expect(cartCubit.state.totalQuantity, 3);
      expect(cartCubit.state.subtotal, 75.0);
    });

    test('Calculates additional option price', () {
      cartCubit.addProduct(product, quantity: 2, selectedOption: largeOption);

      expect(cartCubit.state.totalQuantity, 2);
      expect(cartCubit.state.subtotal, 60.0);
    });

    test('Keeps different product options separate', () {
      cartCubit.addProduct(product);

      cartCubit.addProduct(product, selectedOption: largeOption);

      expect(cartCubit.state.items.length, 2);
      expect(cartCubit.state.subtotal, 55.0);
    });

    test('Respects maximum quantity', () {
      cartCubit.addProduct(product, quantity: 100);

      expect(cartCubit.state.totalQuantity, CartCubit.maxQuantityPerItem);
    });

    test('Rejects invalid quantities', () {
      cartCubit.addProduct(product, quantity: 0);
      cartCubit.addProduct(product, quantity: -1);

      expect(cartCubit.state.isEmpty, isTrue);
    });

    test('Removes item when quantity reaches zero', () {
      cartCubit.addProduct(product);

      final key = cartCubit.state.items.first.cartKey;

      cartCubit.decreaseQuantity(key);

      expect(cartCubit.state.isEmpty, isTrue);
    });

    test('Clears the cart', () {
      cartCubit.addProduct(product, quantity: 3);
      cartCubit.clearCart();

      expect(cartCubit.state.isEmpty, isTrue);
      expect(cartCubit.state.subtotal, 0.0);
    });
  });
}
