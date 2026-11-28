import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/network/dio_helper.dart';
import 'features/cart/presentation/manager/cart_bloc.dart';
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
    // MultiBlocProvider يسمح لنا بتوفير أكثر من Cubit/Bloc معاً
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCubit(HomeRepo(DioHelper()))..fetchInitialData(),
        ),
        BlocProvider(
          create: (context) => CartBloc(),
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Laza App',
        home: HomeScreen(),
      ),
    );
  }
}
