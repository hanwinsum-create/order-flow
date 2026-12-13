import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/menu_item.dart';
import '../domain/menu_repository.dart';

sealed class MenuState {
  const MenuState();
}

final class MenuLoading extends MenuState {
  const MenuLoading();
}

final class MenuLoaded extends MenuState {
  MenuLoaded(List<MenuItem> items) : items = List.unmodifiable(items);

  final List<MenuItem> items;
}

final class MenuFailure extends MenuState {
  const MenuFailure();
}

class MenuCubit extends Cubit<MenuState> {
  MenuCubit(this._repository) : super(const MenuLoading());

  final MenuRepository _repository;

  Future<void> load() async {
    emit(const MenuLoading());
    try {
      final items = await _repository.fetchMenu();
      if (!isClosed) emit(MenuLoaded(items));
    } on Exception catch (error, stackTrace) {
      if (isClosed) return;
      addError(error, stackTrace);
      emit(const MenuFailure());
    }
  }
}
