import 'package:equatable/equatable.dart';

import '../../../home/data/models/product_model.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

// 1. حدث إضافة منتج إلى السلة
class AddToCartEvent extends CartEvent {
  final ProductModel product;
  const AddToCartEvent(this.product);

  @override
  List<Object> get props => [product];
}

// 2. حدث حذف منتج بالكامل من السلة
class RemoveFromCartEvent extends CartEvent {
  final int productId;
  const RemoveFromCartEvent(this.productId);

  @override
  List<Object> get props => [productId];
}

// 3. حدث تحديث الكمية (زيادة +1 أو إنقاص -1)
class UpdateQuantityEvent extends CartEvent {
  final int productId;
  final int newQuantity;
  const UpdateQuantityEvent({
    required this.productId,
    required this.newQuantity,
  });

  @override
  List<Object> get props => [productId, newQuantity];
}
