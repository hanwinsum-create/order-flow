import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'features/cart/domain/cart_line.dart';
import 'features/cart/presentation/cart_cubit.dart';
import 'features/menu/domain/menu_item.dart';

void main() => runApp(const OrderFlow());

class OrderFlow extends StatelessWidget {
  const OrderFlow({
    super.key,
    this.menuItem = const MenuItem(
      id: 1,
      name: '아메리카노',
      price: 4500,
      description: '에스프레소에 물을 더한 커피',
    ),
  });

  final MenuItem menuItem;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: const Color(0xff006759)),
    home: BlocProvider(
      create: (_) => CartCubit(menuItem),
      child: const TablePage(),
    ),
  );
}

class TablePage extends StatelessWidget {
  const TablePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartCubit>();
    return Scaffold(
      appBar: AppBar(title: const Text('OrderFlow   /   01번 테이블')),
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Card(
              margin: const EdgeInsets.all(20),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: BlocBuilder<CartCubit, CartLine>(
                  builder: (context, line) => Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.local_cafe_outlined, size: 40),
                      const SizedBox(height: 16),
                      Text(
                        line.menuItem.name,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      Text(
                        '한 잔 ${line.menuItem.price}원 · 최대 ${CartLine.maxQuantity}잔',
                      ),
                      const Divider(height: 36),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton.outlined(
                            tooltip: '한 잔 빼기',
                            onPressed: line.quantity == 0 ? null : cart.remove,
                            icon: const Icon(Icons.remove),
                          ),
                          Text('${line.quantity}잔'),
                          IconButton.filled(
                            tooltip: '한 잔 추가',
                            onPressed: line.quantity == CartLine.maxQuantity
                                ? null
                                : cart.add,
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        '합계 ${line.total}원',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      TextButton(
                        onPressed: line.quantity == 0 ? null : cart.reset,
                        child: const Text('초기화'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
