import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo homeRepo;

  // نبدأ بالحالة المبدئية HomeInitial
  HomeCubit(this.homeRepo) : super(HomeInitial());

  // دالة جلب المنتجات
  Future<void> fetchProducts() async {
    // 1. نخبر الواجهة أننا بدأنا التحميل
    emit(HomeLoading());

    // 2. نطلب البيانات من الـ Repo
    final result = await homeRepo.getProducts();

    // 3. نتعامل مع النتيجة باستخدام fold (اليسار للفشل، واليمين للنجاح)
    result.fold(
      (failure) => emit(HomeFailure(failure.errMessage)),
      (products) => emit(HomeSuccess(products)),
    );
  }
}
