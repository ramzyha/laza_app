import 'package:equatable/equatable.dart';

import '../../../home/data/models/product_model.dart';

class CartItemModel extends Equatable {
  final ProductModel product;
  final int quantity;

  const CartItemModel({required this.product, this.quantity = 1});

  // دالة مساعدة لإنشاء نسخة جديدة بكمية معدلة (مبدأ Immutability في Bloc)
  CartItemModel copyWith({int? quantity}) {
    return CartItemModel(product: product, quantity: quantity ?? this.quantity);
  }

  // حساب السعر الإجمالي لهذا العنصر (السعر × الكمية)
  double get totalPrice => product.price * quantity;

  @override
  List<Object> get props => [product, quantity];
}
