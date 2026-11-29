import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../home/data/models/product_model.dart';
import '../../../home/presentation/views/product_details_screen.dart';
import '../manager/search_bloc.dart';
import '../manager/search_event.dart';
import '../manager/search_state.dart';

class SearchScreen extends StatelessWidget {
  final List<ProductModel> allProducts;

  const SearchScreen({super.key, required this.allProducts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'ابحث عن منتج...',
            border: InputBorder.none,
          ),
          onChanged: (value) {
            context.read<SearchBloc>().add(
              SearchQueryChanged(query: value, allProducts: allProducts),
            );
          },
        ),
        actions: [
          // زر فتح نافذة الفلترة
          IconButton(
            icon: const Icon(Icons.tune, color: Color(0xFF9775FA)),
            onPressed: () => _showFilterBottomSheet(context),
          ),
        ],
      ),
      body: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          if (state is SearchInitial) {
            return const Center(
              child: Text(
                'اكتب اسم المنتج أو اضغط على أيقونة الفلتر في الأعلى',
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
            );
          } else if (state is SearchSuccess) {
            if (state.filteredProducts.isEmpty) {
              return const Center(
                child: Text(
                  'لا توجد منتجات مطابقة لخيارات الفلترة',
                  style: TextStyle(fontSize: 16),
                ),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.filteredProducts.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final product = state.filteredProducts[index];
                return ListTile(
                  tileColor: const Color(0xFFF5F6FA),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  leading: Image.network(product.image, width: 50, height: 50),
                  title: Text(
                    product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Row(
                    children: [
                      Text(
                        '\$${product.price}',
                        style: const TextStyle(
                          color: Color(0xFF9775FA),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      Text(' ${product.rating.rate}'),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailsScreen(product: product),
                      ),
                    );
                  },
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  // نافذة الفلترة السفلية (BottomSheet)
  void _showFilterBottomSheet(BuildContext context) {
    final searchBloc = context.read<SearchBloc>();
    double selectedPrice = searchBloc.currentMaxPrice;
    SortOption selectedSort = searchBloc.currentSort;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'الحد الأقصى للسعر',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Slider(
                    value: selectedPrice,
                    min: 10,
                    max: 1000,
                    activeColor: const Color(0xFF9775FA),
                    label: '\$${selectedPrice.round()}',
                    divisions: 99,
                    onChanged: (val) {
                      setModalState(() => selectedPrice = val);
                    },
                  ),
                  Center(
                    child: Text(
                      'أقل من: \$${selectedPrice.round()}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'ترتيب النتائج حسب',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('الأرخص أولاً'),
                        selected: selectedSort == SortOption.priceLowToHigh,
                        onSelected: (_) => setModalState(
                          () => selectedSort = SortOption.priceLowToHigh,
                        ),
                      ),
                      ChoiceChip(
                        label: const Text('الأغلى أولاً'),
                        selected: selectedSort == SortOption.priceHighToLow,
                        onSelected: (_) => setModalState(
                          () => selectedSort = SortOption.priceHighToLow,
                        ),
                      ),
                      ChoiceChip(
                        label: const Text('الأعلى تقييماً'),
                        selected: selectedSort == SortOption.highestRated,
                        onSelected: (_) => setModalState(
                          () => selectedSort = SortOption.highestRated,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9775FA),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        // إرسال حدث الفلترة إلى SearchBloc
                        searchBloc.add(
                          ApplyFilterEvent(
                            maxPrice: selectedPrice,
                            sortOption: selectedSort,
                            allProducts: allProducts,
                          ),
                        );
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'تطبيق الفلترة',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
