import '../models/product.dart';

class CartState {
  final List<Product> items;

  const CartState({this.items = const []});

  int get itemCount => items.length;

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + item.price);

  bool isInCart(Product product) =>
      items.any((item) => item.id == product.id);
}
