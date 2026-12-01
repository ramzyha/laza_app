import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_style.dart';
import '../../../cart/presentation/manager/cart_bloc.dart';
import '../../../cart/presentation/manager/cart_event.dart';
import '../../data/models/product_model.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.cardColor,
        title: Text(
          product.category.toUpperCase(),
          style: AppStyle.subtitleGrey.copyWith(fontSize: 14),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 280,
              width: double.infinity,
              color: theme.cardColor,
              padding: const EdgeInsets.all(24),
              child: Hero(
                tag: product.id,
                child: Image.network(product.image, fit: BoxFit.contain),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          product.title,
                          style: AppStyle.heading1.copyWith(fontSize: 20),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '\$${product.price}',
                        style: AppStyle.priceText.copyWith(fontSize: 22),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        '${product.rating.rate}',
                        style: AppStyle.productTitle,
                      ),
                      Text(
                        ' (${product.rating.count} تقييم)',
                        style: AppStyle.subtitleGrey,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'الوصف',
                    style: AppStyle.heading2,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: AppStyle.bodyText.copyWith(
                      color: theme.textTheme.bodyMedium?.color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9775FA),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                context.read<CartBloc>().add(AddToCartEvent(product));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تمت إضافة المنتج إلى السلة بنجاح'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: Text(
                'إضافة إلى السلة',
                style: AppStyle.buttonText,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
