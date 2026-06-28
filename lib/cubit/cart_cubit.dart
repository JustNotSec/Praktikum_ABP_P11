import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  void addToCart(Product product) {
    if (!state.isInCart(product)) {
      emit(CartState(items: [...state.items, product]));
    }
  }

  void removeFromCart(Product product) {
    emit(CartState(
      items: state.items.where((item) => item.id != product.id).toList(),
    ));
  }

  void clearCart() {
    emit(const CartState());
  }
}
