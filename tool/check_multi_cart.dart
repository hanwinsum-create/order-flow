import 'dart:io';

import 'package:order_flow/features/cart/domain/cart.dart';
import 'package:order_flow/features/menu/domain/menu_item.dart';

void check(bool valid, String label) {
  if (!valid) throw StateError(label);
  stdout.writeln('PASS  $label');
}

void main() {
  const coffee = MenuItem(id: 1, name: '아메리카노', price: 4500, description: '');
  const latte = MenuItem(id: 2, name: '카페라떼', price: 5000, description: '');
  const empty = Cart.empty();
  final one = empty.addItem(coffee);
  final both = one.addItem(latte);
  check(empty.isEmpty && empty.totalPrice == 0, 'empty cart');
  check(one.totalQuantity == 1 && one.totalPrice == 4500, 'first item');
  check(both.items.length == 2 && both.totalPrice == 9500, 'two menus');
  try {
    both.items.clear();
    throw StateError('mutable list');
  } on UnsupportedError {
    stdout.writeln('PASS  unmodifiable list');
  }
  final again = both.addItem(
    MenuItem(id: 1, name: '아메리카노', price: 4500, description: ''),
  );
  check(
    again.items.length == 2 &&
        again.items.first.quantity == 2 &&
        again.items.last.quantity == 1,
    'same menu ID: coffee x2, latte x1',
  );
  check(
    again.totalQuantity == 3 && again.totalPrice == 14000,
    '3 drinks, 14000 won',
  );
  check(
    both.items.first.quantity == 1 && both.totalPrice == 9500,
    'previous state unchanged',
  );
  var full = again;
  for (var i = 0; i < 10; i++) {
    full = full.addItem(latte);
  }
  check(
    full.items.last.quantity == 9 && full.totalQuantity == 11,
    'limit per menu',
  );
  check(identical(again.decreaseItem(999), again), 'missing menu keeps cart');
  final reduced = again.decreaseItem(coffee.id);
  check(
    reduced.items.first.quantity == 1 && reduced.totalPrice == 9500,
    'decrease coffee from 2 to 1',
  );
  final remaining = reduced.decreaseItem(latte.id);
  check(
    remaining.items.single.menuItem.id == coffee.id &&
        remaining.totalPrice == 4500,
    'remove last latte',
  );
  final lastRemoved = remaining.decreaseItem(coffee.id);
  check(
    lastRemoved.isEmpty && lastRemoved.totalPrice == 0,
    'remove final drink',
  );
  final cleared = again.clear();
  check(
    cleared.isEmpty && cleared.totalPrice == 0 && cleared.totalQuantity == 0,
    'clear all drinks',
  );
  check(
    again.totalPrice == 14000 &&
        reduced.items.length == 2 &&
        remaining.totalQuantity == 1,
    'decrease and clear preserve previous carts',
  );
  check(
    identical(lastRemoved.clear(), lastRemoved),
    'clear empty cart returns this',
  );
}
