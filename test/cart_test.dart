import 'package:flutter_test/flutter_test.dart';
import 'package:order_flow/main.dart';

void main() {
  testWidgets('서로 다른 상품을 담고 한 종류를 빼면 나머지 상품만 남는다', (tester) async {
    await tester.pumpWidget(const OrderFlow());
    await tester.pumpAndSettle();
    Future<void> tap(String tooltip) async {
      await tester.tap(find.byTooltip(tooltip));
      await tester.pumpAndSettle();
    }

    await tap('아메리카노 한 잔 추가');
    expect(find.text('합계 4500원'), findsOneWidget);
    await tap('카페라떼 한 잔 추가');
    await tap('아메리카노 한 잔 추가');
    expect(find.text('총 3잔'), findsOneWidget);
    expect(find.text('합계 14000원'), findsOneWidget);
    await tap('카페라떼 한 잔 빼기');
    expect(find.text('합계 9000원'), findsOneWidget);
    await tester.ensureVisible(find.text('초기화'));
    await tester.tap(find.text('초기화'));
    await tester.pumpAndSettle();
    expect(find.text('총 0잔'), findsOneWidget);
    expect(find.text('합계 0원'), findsOneWidget);
  });
}
