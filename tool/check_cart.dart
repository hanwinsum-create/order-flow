import 'dart:io';

import 'package:order_flow/features/cart/domain/cart_line.dart';
import 'package:order_flow/features/menu/domain/menu_item.dart';

void check(bool valid, String message) {
  if (!valid) throw StateError(message);
  stdout.writeln('PASS  $message');
}

void main(List<String> args) {
  const coffee = MenuItem(id: 1, name: '아메리카노', price: 4500, description: '');
  const empty = CartLine.empty(coffee);
  final one = empty.increment();
  final two = one.increment();
  check(empty.quantity == 0 && empty.total == 0, 'initial state');
  check(one.quantity == 1 && two.total == 9000, 'add and calculate');
  var full = empty;
  for (var i = 0; i < 10; i++) {
    full = full.increment();
  }
  check(full.quantity == 9 && full.total == 40500, 'upper bound');
  if (args.contains('--example')) return;
  check(empty.decrement().quantity == 0, 'lower bound');
  final result = two.decrement();
  check(result.quantity == 1 && result.total == 4500, '2 -> 1, total 4500');
  check(
    result.decrement().total == 0 && two.quantity == 2,
    '1 -> 0, original unchanged',
  );
  const latte = MenuItem(id: 2, name: '카페라떼', price: 5000, description: '');
  final pair = const CartLine.empty(latte).increment().increment();
  check(pair.total == 10000 && two.total == 9000, 'different prices');
  final single = pair.decrement();
  check(
    identical(single.menuItem, latte) && single.total == 5000,
    'keep item on decrement',
  );
  final cleared = single.reset();
  check(
    identical(cleared.menuItem, latte) &&
        cleared.quantity == 0 &&
        cleared.total == 0 &&
        cleared.increment().total == 5000,
    'reset and re-add latte',
  );
}
