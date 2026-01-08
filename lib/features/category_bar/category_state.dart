part of 'category_cubit.dart';

@immutable
sealed class CategoryState {}

final class CategoryInitial extends CategoryState {}
final class CategoryLoading extends CategoryState {}
final class CategorySuccess extends CategoryState {
  List categories;
  final String selectedCategory;

  CategorySuccess({
    required this.categories,
    this.selectedCategory = "all",
  });
}
final class CategoryFailure extends CategoryState {
  final String msg;
  CategoryFailure({required this.msg});
}

