import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/dio_helper.dart';
import '../models/product_model.dart';

class HomeRepo {
  final DioHelper dioHelper;

  // نمرر DioHelper عبر الـ Constructor (مبدأ Dependency Injection)
  HomeRepo(this.dioHelper);

  // 1. دالة جلب كل المنتجات
  Future<Either<Failure, List<ProductModel>>> getProducts() async {
    try {
      final response = await dioHelper.getData(endpoint: ApiConstants.products);

      // تحويل القائمة القادمة من السيرفر إلى List<ProductModel>
      List<ProductModel> products = [];
      for (var item in response.data) {
        products.add(ProductModel.fromJson(item));
      }

      return Right(products); // إرجاع النجاح (الجانب الأيمن)
    } catch (e) {
      if (e is DioException) {
        return Left(
          ServerFailure.fromDioException(e),
        ); // إرجاع الفشل (الجانب الأيسر)
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  // 2. دالة جلب الأقسام (Categories)
  Future<Either<Failure, List<String>>> getCategories() async {
    try {
      final response = await dioHelper.getData(
        endpoint: ApiConstants.categories,
      );

      // تحويل البيانات إلى قائمة نصوص
      List<String> categories = List<String>.from(response.data);

      return Right(categories);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  // 3. دالة جلب منتجات قسم معين
  Future<Either<Failure, List<ProductModel>>> getProductsByCategory({
    required String categoryName,
  }) async {
    try {
      final response = await dioHelper.getData(
        endpoint: '${ApiConstants.products}/category/$categoryName',
      );

      List<ProductModel> products = [];
      for (var item in response.data) {
        products.add(ProductModel.fromJson(item));
      }

      return Right(products);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}
