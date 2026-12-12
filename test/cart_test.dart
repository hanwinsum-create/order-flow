import 'package:flutter_test/flutter_test.dart';
import 'package:order_flow/main.dart';

void main() {
  testWidgets('수량에 따라 합계가 바뀐다', (tester) async {
    await tester.pumpWidget(const OrderFlow());
    await tester.tap(find.byTooltip('한 잔 추가'));
    await tester.pump();
    expect(find.text('합계 4500원'), findsOneWidget);
    await tester.tap(find.byTooltip('한 잔 빼기'));
    await tester.pump();
    expect(find.text('합계 0원'), findsOneWidget);
  });
}
