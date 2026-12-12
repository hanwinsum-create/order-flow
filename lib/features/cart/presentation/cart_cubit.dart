import 'package:flutter_bloc/flutter_bloc.dart';

import '../../menu/domain/menu_item.dart';
import '../domain/cart_line.dart';

class CartCubit extends Cubit<CartLine> {
  CartCubit(MenuItem menuItem) : super(CartLine.empty(menuItem));

  void add() => emit(state.increment());
  void remove() => emit(state.decrement());
  void reset() => emit(state.reset());
}
