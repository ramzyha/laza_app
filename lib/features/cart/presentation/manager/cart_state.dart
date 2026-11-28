import 'package:equatable/equatable.dart';

import '../../data/models/cart_item_model.dart';

class CartState extends Equatable {
  final List<CartItemModel> items;

  const CartState({this.items = const []});

  // حساب السعر الإجمالي للسلة بالكامل تلقائياً
  double get totalAmount {
    return items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // حساب عدد القطع الإجمالي (لإظهاره فوق أيقونة السلة)
  int get totalItemsCount {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  @override
  List<Object> get props => [items];
}
