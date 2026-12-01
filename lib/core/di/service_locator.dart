import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/data/repos/auth_repo.dart';
import '../../features/auth/presentation/manager/auth_cubit.dart';
import '../../features/cart/presentation/manager/cart_bloc.dart';
import '../../features/home/data/repos/home_repo.dart';
import '../../features/home/presentation/manager/home_cubit.dart';
import '../../features/search/presentation/manager/search_bloc.dart';
import '../network/dio_helper.dart';
import '../theme/theme_cubit.dart';
import '../theme/locale_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // 1. تهيئة وحفظ نسخة SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // 2. تسجيل ThemeCubit
  getIt.registerFactory<ThemeCubit>(
      () => ThemeCubit(getIt<SharedPreferences>()));

  // 3. محرك الشبكة والـ Repos
  getIt.registerLazySingleton<DioHelper>(() => DioHelper());
  getIt.registerLazySingleton<HomeRepo>(() => HomeRepo(getIt<DioHelper>()));
  getIt.registerLazySingleton<AuthRepo>(() => AuthRepo(getIt<DioHelper>()));
  getIt.registerFactory<LocaleCubit>(
      () => LocaleCubit(getIt<SharedPreferences>()));

  // 4. تسجيل الـ Cubits و Blocs
  getIt.registerFactory<HomeCubit>(() => HomeCubit(getIt<HomeRepo>()));
  getIt.registerFactory<CartBloc>(() => CartBloc());
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepo>()));
  getIt.registerFactory<SearchBloc>(() => SearchBloc());
}
