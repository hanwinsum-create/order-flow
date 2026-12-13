import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:order_flow/features/menu/domain/menu_item.dart';
import 'package:order_flow/features/menu/domain/menu_repository.dart';
import 'package:order_flow/main.dart';

class _TestRepository implements MenuRepository {
  _TestRepository(this._fetch);

  final Future<List<MenuItem>> Function() _fetch;

  @override
  Future<List<MenuItem>> fetchMenu() => _fetch();
}

void main() {
  testWidgets('메뉴를 기다리다가 빈 목록을 안내한다', (tester) async {
    final pending = Completer<List<MenuItem>>();
    final repository = _TestRepository(() => pending.future);
    await tester.pumpWidget(OrderFlow(menuRepository: repository));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    pending.complete([]);
    await tester.pumpAndSettle();
    expect(find.text('현재 주문 가능한 메뉴가 없어요.'), findsOneWidget);
  });

  testWidgets('조회 실패 후 재시도하고 새 메뉴를 장바구니에 담는다', (tester) async {
    var calls = 0;
    final repository = _TestRepository(() async {
      if (++calls == 1) throw Exception('offline');
      return const [MenuItem(id: 3, name: '홍차', price: 3900, description: '')];
    });
    await tester.pumpWidget(OrderFlow(menuRepository: repository));
    await tester.pumpAndSettle();
    await tester.tap(find.text('다시 시도'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('홍차 한 잔 추가'));
    await tester.pumpAndSettle();
    expect(find.text('합계 3900원'), findsOneWidget);
    expect(calls, 2);
  });
}
