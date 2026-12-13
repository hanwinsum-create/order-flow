import '../domain/menu_item.dart';
import '../domain/menu_repository.dart';

final class LocalMenuRepository implements MenuRepository {
  const LocalMenuRepository();

  @override
  Future<List<MenuItem>> fetchMenu() async => const [
    MenuItem(id: 1, name: '아메리카노', price: 4500, description: '에스프레소에 물을 더한 커피'),
    MenuItem(id: 2, name: '카페라떼', price: 5000, description: '에스프레소에 우유를 더한 커피'),
  ];
}
