import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/network/dio_helper.dart';
import 'features/home/data/repos/home_repo.dart';
import 'features/home/presentation/manager/home_cubit.dart';
import 'features/home/presentation/views/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LazaApp());
}

class LazaApp extends StatelessWidget {
  const LazaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Laza App',
      // توفير HomeCubit للشاشة الرئيسية وطلب المنتجات فوراً عبر (..fetchProducts())
      home: BlocProvider(
        create: (context) => HomeCubit(HomeRepo(DioHelper()))..fetchProducts(),
        child: const HomeScreen(),
      ),
    );
  }
}
