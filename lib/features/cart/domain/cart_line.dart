import '../../menu/domain/menu_item.dart';

final class CartLine {
  const CartLine._(this.menuItem, this.quantity);
  const CartLine.empty(MenuItem menuItem) : this._(menuItem, 0);

  static const maxQuantity = 9;
  final MenuItem menuItem;
  final int quantity;
  int get total => menuItem.price * quantity;

  CartLine increment() {
    if (quantity >= maxQuantity) return this;
    return CartLine._(menuItem, quantity + 1);
  }

  CartLine decrement() {
    if (quantity == 0) return this;
    return CartLine._(menuItem, quantity - 1);
  }

  CartLine reset() {
    if (quantity == 0) return this;
    return CartLine.empty(menuItem);
  }
}
