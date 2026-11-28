import 'package:equatable/equatable.dart';
import '../../data/models/product_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<ProductModel> products;
  final List<String> categories;
  final String selectedCategory;

  const HomeSuccess({
    required this.products,
    required this.categories,
    required this.selectedCategory,
  });

  @override
  List<Object> get props => [products, categories, selectedCategory];
}

class HomeFailure extends HomeState {
  final String errMessage;
  const HomeFailure(this.errMessage);

  @override
  List<Object> get props => [errMessage];
}
