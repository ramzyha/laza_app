import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/theme/locale_cubit.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../cart/presentation/manager/cart_bloc.dart';
import '../../../cart/presentation/manager/cart_event.dart';
import '../../../cart/presentation/manager/cart_state.dart';
import '../../../cart/presentation/views/cart_screen.dart';
import '../../../search/presentation/manager/search_bloc.dart';
import '../../../search/presentation/views/search_screen.dart';
import '../manager/home_cubit.dart';
import '../manager/home_state.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laza Store'),
        centerTitle: true,
        leading: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, currentMode) {
            IconData modeIcon = Icons.brightness_auto;
            if (currentMode == ThemeMode.light) modeIcon = Icons.light_mode;
            if (currentMode == ThemeMode.dark) modeIcon = Icons.dark_mode;

            return PopupMenuButton<ThemeMode>(
              icon: Icon(modeIcon),
              tooltip: 'تغيير المظهر',
              onSelected: (ThemeMode selectedMode) {
                context.read<ThemeCubit>().changeTheme(selectedMode);
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: ThemeMode.light,
                  child: Row(
                    children: [
                      Icon(Icons.light_mode, color: Colors.orange),
                      SizedBox(width: 8),
                      Text('الوضع النهاري'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: ThemeMode.dark,
                  child: Row(
                    children: [
                      Icon(Icons.dark_mode, color: Color(0xFF9775FA)),
                      SizedBox(width: 8),
                      Text('الوضع الليلي'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: ThemeMode.system,
                  child: Row(
                    children: [
                      Icon(Icons.brightness_auto, color: Colors.grey),
                      SizedBox(width: 8),
                      Text('افتراضي الموبايل'),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        actions: [
          BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return TextButton(
                onPressed: () => context.read<LocaleCubit>().toggleLanguage(),
                child: Text(
                  locale.languageCode == 'ar' ? 'EN' : 'عربي',
                  style: AppStyle.productTitle.copyWith(
                    color: const Color(0xFF9775FA),
                  ),
                ),
              );
            },
          ),
          BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeSuccess) {
                return IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider(
                          create: (_) => getIt<SearchBloc>(),
                          child: SearchScreen(allProducts: state.products),
                        ),
                      ),
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
          BlocBuilder<CartBloc, CartState>(
            builder: (context, cartState) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartScreen()),
                      );
                    },
                  ),
                  if (cartState.totalItemsCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: const Color(0xFF9775FA),
                        child: Text(
                          '${cartState.totalItemsCount}',
                          style: const TextStyle(
                              fontSize: 10, color: Colors.white),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF9775FA)),
            );
          } else if (state is HomeFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.errMessage,
                    style: AppStyle.bodyText.copyWith(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<HomeCubit>().fetchInitialData(),
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          } else if (state is HomeSuccess) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 45,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final category = state.categories[index];
                        final isSelected = category == state.selectedCategory;
                        return ChoiceChip(
                          label: Text(
                            category.toUpperCase(),
                            style: AppStyle.subtitleGrey.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : (isDark ? Colors.white70 : Colors.black),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          selected: isSelected,
                          selectedColor: const Color(0xFF9775FA),
                          backgroundColor: theme.cardColor,
                          onSelected: (_) {
                            context
                                .read<HomeCubit>()
                                .filterByCategory(category);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      itemCount: state.products.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.65,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                      ),
                      itemBuilder: (context, index) {
                        final product = state.products[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductDetailsScreen(product: product),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: theme.cardColor,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Center(
                                    child: Hero(
                                      tag: product.id,
                                      child: Image.network(product.image,
                                          fit: BoxFit.contain),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  product.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppStyle.productTitle,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '\$${product.price}',
                                      style: AppStyle.priceText,
                                    ),
                                    InkWell(
                                      onTap: () {
                                        context
                                            .read<CartBloc>()
                                            .add(AddToCartEvent(product));
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content:
                                                Text('تمت الإضافة إلى السلة'),
                                            duration:
                                                Duration(milliseconds: 700),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF9775FA),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: const Icon(Icons.add,
                                            color: Colors.white, size: 18),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
