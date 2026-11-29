import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/service_locator.dart';
import 'features/auth/presentation/manager/auth_cubit.dart';
import 'features/auth/presentation/views/login_screen.dart';
import 'features/cart/presentation/manager/cart_bloc.dart';
import 'features/home/presentation/manager/home_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();
  runApp(const LazaApp());
}

class LazaApp extends StatelessWidget {
  const LazaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<HomeCubit>()..fetchInitialData(),
        ),
        BlocProvider(create: (context) => getIt<CartBloc>()),
        BlocProvider(create: (context) => getIt<AuthCubit>()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Laza App',
        home: LoginScreen(),
      ),
    );
  }
}
