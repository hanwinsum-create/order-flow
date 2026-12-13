import '../../menu/domain/menu_item.dart';
import 'cart_line.dart';

final class Cart {
  const Cart.empty() : items = const [];
  Cart._(List<CartLine> lines) : items = List.unmodifiable(lines);

  final List<CartLine> items;

  bool get isEmpty => items.isEmpty;
  int get totalQuantity => items.fold(0, (sum, line) => sum + line.quantity);
  int get totalPrice => items.fold(0, (sum, line) => sum + line.total);

  Cart addItem(MenuItem menuItem) {
    final index = items.indexWhere((line) => line.menuItem.id == menuItem.id);
    if (index == -1) {
      final firstLine = CartLine.empty(menuItem).increment();
      return Cart._([...items, firstLine]);
    } else {
      final newItems = [...items];
      newItems[index] = items[index].increment();
      return Cart._(newItems);
    }
  }

  Cart decreaseItem(int menuId) {
    final index = items.indexWhere((line) => line.menuItem.id == menuId);

    if (index == -1) return this;

    final newItems = [...items];

    if (items[index].quantity > 1) {
      newItems[index] = items[index].decrement();
    } else {
      newItems.removeAt(index);
    }

    return Cart._(newItems);
  }

  Cart clear() {
    if (isEmpty) {
      return this;
    }
    return Cart.empty();
  }
}
