import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repos/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo homeRepo;

  // نحتفظ بالأقسام والقسم المختار داخل الـ Cubit
  List<String> categories = ['All'];
  String selectedCategory = 'All';

  HomeCubit(this.homeRepo) : super(HomeInitial());

  // جلب البيانات الأولية (الأقسام + كل المنتجات)
  Future<void> fetchInitialData() async {
    emit(HomeLoading());

    // 1. جلب الأقسام أولاً
    final categoriesResult = await homeRepo.getCategories();
    categoriesResult.fold(
      (failure) => null, // نكتفي بقسم All إذا فشل جلب الأقسام
      (fetchedCategories) {
        categories = ['All', ...fetchedCategories];
      },
    );

    // 2. جلب كل المنتجات
    await filterByCategory('All');
  }

  // تصفية المنتجات عند الضغط على أي قسم
  Future<void> filterByCategory(String category) async {
    selectedCategory = category;
    emit(HomeLoading());

    final result = category == 'All'
        ? await homeRepo.getProducts()
        : await homeRepo.getProductsByCategory(categoryName: category);

    result.fold(
      (failure) => emit(HomeFailure(failure.errMessage)),
      (products) => emit(
        HomeSuccess(
          products: products,
          categories: categories,
          selectedCategory: selectedCategory,
        ),
      ),
    );
  }
}
