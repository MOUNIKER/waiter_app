import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:waiter_app/domain/entities/item.dart';
import 'menu_event.dart';
import 'menu_state.dart';
import '../../../domain/usecases/get_categories.dart';
import '../../../domain/usecases/get_items_by_category.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final GetCategories getCategories;
  final GetItemsByCategory getItemsByCategory;

  MenuBloc({required this.getCategories, required this.getItemsByCategory}) : super(MenuInitial()) {
    on<LoadMenu>((event, emit) async {
      emit(MenuLoading());
      try {
        final cats = await getCategories();
        final firstId = cats.isNotEmpty ? cats[0].id : '';
        final items = firstId.isNotEmpty ? await getItemsByCategory(firstId) : <Item>[];
        emit(MenuLoaded(categories: cats, items: items, selectedCategoryId: firstId));
      } catch (e) {
        emit(MenuError(e.toString()));
      }
    });

    on<SelectCategory>((event, emit) async {
      if (state is MenuLoaded) {
        final loaded = state as MenuLoaded;
        emit(MenuLoading());
        try {
          final items = await getItemsByCategory(event.categoryId);
          emit(MenuLoaded(categories: loaded.categories, items: items, selectedCategoryId: event.categoryId));
        } catch (e) {
          emit(MenuError(e.toString()));
        }
      }
    });
  }
}
