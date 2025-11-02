part of 'toggle_between_sub_categories_cubit.dart';

sealed class ToggleBetweenSubCategoriesState {
   int index;

  ToggleBetweenSubCategoriesState({required this.index});
}

final class ToggleBetweenSubCategoriesInitial extends ToggleBetweenSubCategoriesState {
  ToggleBetweenSubCategoriesInitial() : super(index: 0);
}


final class ToggleBetweenSubCategoriesChanged extends ToggleBetweenSubCategoriesState {
  ToggleBetweenSubCategoriesChanged({required super.index});
}

