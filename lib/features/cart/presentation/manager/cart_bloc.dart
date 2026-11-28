import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/cart_item_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    // 1. معالجة حدث الإضافة للسلة
    on<AddToCartEvent>((event, emit) {
      final updatedItems = List<CartItemModel>.from(state.items);

      // البحث هل المنتج موجود مسبقاً في السلة؟
      final index = updatedItems.indexWhere(
        (item) => item.product.id == event.product.id,
      );

      if (index != -1) {
        // إذا كان موجوداً، نزيد الكمية بمقدار 1 باستخدام copyWith
        updatedItems[index] = updatedItems[index].copyWith(
          quantity: updatedItems[index].quantity + 1,
        );
      } else {
        // إذا كان جديداً، نضيفه للسلة بكمية 1
        updatedItems.add(CartItemModel(product: event.product, quantity: 1));
      }

      emit(CartState(items: updatedItems));
    });

    // 2. معالجة حدث الحذف من السلة
    on<RemoveFromCartEvent>((event, emit) {
      final updatedItems = state.items
          .where((item) => item.product.id != event.productId)
          .toList();
      emit(CartState(items: updatedItems));
    });

    // 3. معالجة حدث تعديل الكمية (+ أو -)
    on<UpdateQuantityEvent>((event, emit) {
      final updatedItems = List<CartItemModel>.from(state.items);
      final index = updatedItems.indexWhere(
        (item) => item.product.id == event.productId,
      );

      if (index != -1) {
        if (event.newQuantity <= 0) {
          // إذا أصبحت الكمية 0 نحذف المنتج من السلة
          updatedItems.removeAt(index);
        } else {
          updatedItems[index] = updatedItems[index].copyWith(
            quantity: event.newQuantity,
          );
        }
        emit(CartState(items: updatedItems));
      }
    });
  }
}
