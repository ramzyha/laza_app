import 'package:get_it/get_it.dart';

import '../../features/cart/presentation/manager/cart_bloc.dart';
import '../../features/home/data/repos/home_repo.dart';
import '../../features/home/presentation/manager/home_cubit.dart';
import '../network/dio_helper.dart';
import '../../features/search/presentation/manager/search_bloc.dart';
import '../../features/auth/data/repos/auth_repo.dart';
import '../../features/auth/presentation/manager/auth_cubit.dart';

// إنشاء النسخة العالمية من GetIt
final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<AuthRepo>(() => AuthRepo(getIt<DioHelper>()));
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepo>()));

  // 1. تسجيل محرك الشبكة (نسخة واحدة كسولة طوال عمر التطبيق)
  getIt.registerLazySingleton<DioHelper>(() => DioHelper());

  // 2. تسجيل المستودع (يأخذ DioHelper تلقائياً من getIt)
  getIt.registerLazySingleton<HomeRepo>(() => HomeRepo(getIt<DioHelper>()));

  // 3. تسجيل الـ Cubit والـ Bloc (Factory لينشئ نسخة جديدة كلما طُلب)
  getIt.registerFactory<HomeCubit>(() => HomeCubit(getIt<HomeRepo>()));
  getIt.registerFactory<CartBloc>(() => CartBloc());
  getIt.registerFactory<SearchBloc>(() => SearchBloc());
}
