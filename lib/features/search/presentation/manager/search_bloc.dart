import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';
import '../../../home/data/models/product_model.dart';
import 'search_event.dart';
import 'search_state.dart';

EventTransformer<T> debounce<T>(Duration duration) {
  return (events, mapper) => events.debounceTime(duration).flatMap(mapper);
}

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  // نحتفظ بقيم البحث والفلتر الحالية داخل الـ Bloc
  String currentQuery = '';
  double currentMaxPrice = 1000.0;
  SortOption currentSort = SortOption.none;

  SearchBloc() : super(SearchInitial()) {
    // 1. عند كتابة نص في البحث
    on<SearchQueryChanged>(
      (event, emit) {
        currentQuery = event.query;
        _filterAndEmit(event.allProducts, emit);
      },
      transformer: debounce(const Duration(milliseconds: 500)),
    );

    // 2. عند تطبيق الفلتر من النافذة السفلية
    on<ApplyFilterEvent>((event, emit) {
      currentMaxPrice = event.maxPrice;
      currentSort = event.sortOption;
      _filterAndEmit(event.allProducts, emit);
    });
  }

  // دالة موحدة تجمع بين (الاسم + السعر + الترتيب)
  void _filterAndEmit(List<ProductModel> allProducts, Emitter<SearchState> emit) {
    // أ. الفلترة حسب الاسم والسعر الأقصى
    List<ProductModel> results = allProducts.where((product) {
      final matchesQuery = currentQuery.trim().isEmpty ||
          product.title.toLowerCase().contains(currentQuery.toLowerCase());
      final matchesPrice = product.price <= currentMaxPrice;
      return matchesQuery && matchesPrice;
    }).toList();

    // ب. الترتيب حسب اختيار المستخدم
    if (currentSort == SortOption.priceLowToHigh) {
      results.sort((a, b) => a.price.compareTo(b.price));
    } else if (currentSort == SortOption.priceHighToLow) {
      results.sort((a, b) => b.price.compareTo(a.price));
    } else if (currentSort == SortOption.highestRated) {
      results.sort((a, b) => b.rating.rate.compareTo(a.rating.rate));
    }

    emit(SearchSuccess(results));
  }
}
