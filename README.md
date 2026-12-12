# OrderFlow

Flutter 테이블오더와 매장 POS 사이의 주문 동기화를 연습하는 개인 프로젝트.

## Day 1 · 수량 변경

현재 단일 메뉴의 수량 추가 예제까지 구현했다. 감소는 연습 과제이며 주문 서버와 결제는 아직 연결하지 않았다.

1. lib/features/cart/domain/cart_line.dart에서 increment()를 읽는다.
2. lib/features/cart/presentation/cart_cubit.dart에서 state와 emit을 찾고 lib/main.dart의 BlocBuilder까지 따라간다.
3. decrement()를 완성한다. 기존 객체는 그대로 두고 수량은 0 이상으로 유지한다. 합계는 수량에서 계산한다.

프로젝트 폴더에서 외부 패키지 없이 예제와 전체 과제를 각각 확인한다.

```powershell
dart tool/check_cart.dart --example
dart tool/check_cart.dart
```

전체 검사에서 PASS 6개가 나오면 수량 규칙 과제 완료. Flutter 의존성 설치 후 화면을 검증한다.

```powershell
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

## 다음 단계

- 메뉴 조회와 장바구니를 연결한다.
- REST로 주문을 생성하고 Socket.IO로 접수 상태를 반영한다.
- 중복 이벤트와 재연결 후 누락된 주문을 테스트한다.
- 실제 PG 거래 없이 결제 성공과 실패를 시연한다.
