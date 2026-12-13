import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../cart/domain/cart.dart';
import '../../cart/presentation/cart_cubit.dart';
import '../domain/menu_item.dart';
import 'menu_cubit.dart';
import 'menu_row.dart';

class TablePage extends StatelessWidget {
  const TablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OrderFlow   /   01번 테이블')),
      body: BlocBuilder<MenuCubit, MenuState>(
        builder: (context, state) => switch (state) {
          MenuLoading() => const Center(child: CircularProgressIndicator()),
          MenuFailure() => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('메뉴를 불러오지 못했어요.'),
                TextButton(
                  onPressed: context.read<MenuCubit>().load,
                  child: const Text('다시 시도'),
                ),
              ],
            ),
          ),
          MenuLoaded(:final items) =>
            items.isEmpty
                ? const Center(child: Text('현재 주문 가능한 메뉴가 없어요.'))
                : _MenuList(menu: items),
        },
      ),
    );
  }
}

class _MenuList extends StatelessWidget {
  const _MenuList({required this.menu});
  final List<MenuItem> menu;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CartCubit>();
    return Center(
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Card(
            margin: const EdgeInsets.all(20),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: BlocBuilder<CartCubit, Cart>(
                builder: (context, cart) => Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final item in menu) ...[
                      MenuRow(
                        item: item,
                        quantity:
                            cart.items
                                .where((line) => line.menuItem.id == item.id)
                                .firstOrNull
                                ?.quantity ??
                            0,
                      ),
                      const Divider(height: 32),
                    ],
                    Text('총 ${cart.totalQuantity}잔'),
                    Text(
                      '합계 ${cart.totalPrice}원',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    TextButton(
                      onPressed: cart.isEmpty ? null : cubit.clear,
                      child: const Text('초기화'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
