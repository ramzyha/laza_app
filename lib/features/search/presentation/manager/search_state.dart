import 'package:equatable/equatable.dart';

import '../../../home/data/models/product_model.dart';

abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

// الحالة المبدئية قبل كتابة أي حرف
class SearchInitial extends SearchState {}

// حالة نجاح البحث وعرض النتائج المفلترة
class SearchSuccess extends SearchState {
  final List<ProductModel> filteredProducts;
  const SearchSuccess(this.filteredProducts);

  @override
  List<Object> get props => [filteredProducts];
}
