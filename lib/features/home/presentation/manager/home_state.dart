import 'package:equatable/equatable.dart';

import '../../data/models/product_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

// 1. الحالة المبدئية
class HomeInitial extends HomeState {}

// 2. حالة التحميل
class HomeLoading extends HomeState {}

// 3. حالة النجاح (تحمل قائمة المنتجات معها)
class HomeSuccess extends HomeState {
  final List<ProductModel> products;
  const HomeSuccess(this.products);

  @override
  List<Object> get props => [products];
}

// 4. حالة الفشل (تحمل رسالة الخطأ معها)
class HomeFailure extends HomeState {
  final String errMessage;
  const HomeFailure(this.errMessage);

  @override
  List<Object> get props => [errMessage];
}
