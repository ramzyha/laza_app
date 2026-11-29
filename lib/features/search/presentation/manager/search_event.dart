import 'package:equatable/equatable.dart';

import '../../../home/data/models/product_model.dart';

// أنواع الترتيب المتاحة
enum SortOption { none, priceLowToHigh, priceHighToLow, highestRated }

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object> get props => [];
}

// 1. حدث تغيير نص البحث
class SearchQueryChanged extends SearchEvent {
  final String query;
  final List<ProductModel> allProducts;

  const SearchQueryChanged({required this.query, required this.allProducts});

  @override
  List<Object> get props => [query, allProducts];
}

// 2. حدث تطبيق الفلتر والترتيب
class ApplyFilterEvent extends SearchEvent {
  final double maxPrice;
  final SortOption sortOption;
  final List<ProductModel> allProducts;

  const ApplyFilterEvent({
    required this.maxPrice,
    required this.sortOption,
    required this.allProducts,
  });

  @override
  List<Object> get props => [maxPrice, sortOption, allProducts];
}
