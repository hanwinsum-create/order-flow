import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'features/cart/presentation/cart_cubit.dart';
import 'features/menu/data/local_menu_repository.dart';
import 'features/menu/domain/menu_repository.dart';
import 'features/menu/presentation/menu_cubit.dart';
import 'features/menu/presentation/table_page.dart';

void main() => runApp(const OrderFlow());

class OrderFlow extends StatelessWidget {
  const OrderFlow({
    super.key,
    this.menuRepository = const LocalMenuRepository(),
  });

  final MenuRepository menuRepository;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorSchemeSeed: const Color(0xff006759),
      splashFactory: InkRipple.splashFactory,
    ),
    home: MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MenuCubit(menuRepository)..load()),
        BlocProvider(create: (_) => CartCubit()),
      ],
      child: const TablePage(),
    ),
  );
}
