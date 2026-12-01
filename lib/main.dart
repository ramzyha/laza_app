import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/di/service_locator.dart';
import 'core/theme/locale_cubit.dart';
import 'core/theme/theme_app.dart';
import 'core/theme/theme_cubit.dart';
import 'features/auth/presentation/manager/auth_cubit.dart';
import 'features/auth/presentation/views/login_screen.dart';
import 'features/cart/presentation/manager/cart_bloc.dart';
import 'features/home/presentation/manager/home_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(const LazaApp());
}

class LazaApp extends StatelessWidget {
  const LazaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<ThemeCubit>()),
        BlocProvider(create: (_) => getIt<LocaleCubit>()),
        BlocProvider(create: (_) => getIt<HomeCubit>()..fetchInitialData()),
        BlocProvider(create: (_) => getIt<CartBloc>()),
        BlocProvider(create: (_) => getIt<AuthCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, currentThemeMode) {
          return BlocBuilder<LocaleCubit, Locale>(
            builder: (context, currentLocale) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Laza App',
                theme: ThemeApp.lightTheme,
                darkTheme: ThemeApp.darkTheme,
                themeMode: currentThemeMode,
                locale: currentLocale,
                supportedLocales: const [Locale('ar'), Locale('en')],
                localizationsDelegates: const [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                home: const LoginScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
