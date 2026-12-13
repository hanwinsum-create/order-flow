import 'package:flutter_bloc/flutter_bloc.dart';

import '../../menu/domain/menu_item.dart';
import '../domain/cart.dart';

class CartCubit extends Cubit<Cart> {
  CartCubit() : super(const Cart.empty());

  void addItem(MenuItem item) => emit(state.addItem(item));
  void decreaseItem(int menuId) => emit(state.decreaseItem(menuId));
  void clear() => emit(state.clear());
}
