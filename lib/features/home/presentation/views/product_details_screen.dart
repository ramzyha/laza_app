import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cart/presentation/manager/cart_bloc.dart';
import '../../../cart/presentation/manager/cart_event.dart';
import '../../data/models/product_model.dart';

class ProductDetailsScreen extends StatelessWidget {
  // نستقبل كائن المنتج كاملاً من الشاشة الرئيسية
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F6FA),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          product.category.toUpperCase(),
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 1. صورة المنتج الكبيرة مع حركة Hero سلسة
          Container(
            height: 280,
            width: double.infinity,
            color: const Color(0xFFF5F6FA),
            padding: const EdgeInsets.all(24),
            child: Hero(
              tag: product.id,
              child: Image.network(product.image, fit: BoxFit.contain),
            ),
          ),
          // 2. تفاصيل المنتج (العنوان، السعر، التقييم، الوصف)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: SingleChildScrollView(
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
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '\$${product.price}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF9775FA),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // شريط التقييم (Rating)
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          '${product.rating.rate}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          ' (${product.rating.count} تقييم)',
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'الوصف',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      // 3. زر الإضافة للسلة في أسفل الشاشة مثل تصميم Laza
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
                // إرسال حدث الإضافة إلى CartBloc المشترك
                context.read<CartBloc>().add(AddToCartEvent(product));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تمت إضافة المنتج إلى السلة بنجاح'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: const Text(
                'إضافة إلى السلة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
