import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../cart/domain/cart_line.dart';
import '../../cart/presentation/cart_cubit.dart';
import '../domain/menu_item.dart';

class MenuRow extends StatelessWidget {
  const MenuRow({super.key, required this.item, required this.quantity});

  final MenuItem item;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CartCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.name, style: Theme.of(context).textTheme.titleLarge),
        Text('한 잔 ${item.price}원 · 최대 ${CartLine.maxQuantity}잔'),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton.outlined(
              tooltip: '${item.name} 한 잔 빼기',
              onPressed: quantity == 0
                  ? null
                  : () => cubit.decreaseItem(item.id),
              icon: const Icon(Icons.remove),
            ),
            Text('$quantity잔'),
            IconButton.filled(
              tooltip: '${item.name} 한 잔 추가',
              onPressed: quantity >= CartLine.maxQuantity
                  ? null
                  : () => cubit.addItem(item),
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }
}
