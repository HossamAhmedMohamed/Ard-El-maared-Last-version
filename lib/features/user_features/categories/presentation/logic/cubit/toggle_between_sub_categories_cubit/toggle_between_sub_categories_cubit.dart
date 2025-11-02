import 'package:flutter_bloc/flutter_bloc.dart';
part 'toggle_between_sub_categories_state.dart';

class ToggleBetweenSubCategoriesCubit extends Cubit<ToggleBetweenSubCategoriesState> {
  ToggleBetweenSubCategoriesCubit() : super(ToggleBetweenSubCategoriesInitial());


  Future<void> toggleBetweenSubCategories(int index) async {
     emit(ToggleBetweenSubCategoriesChanged(
      index: index,
    ));
  }
}
