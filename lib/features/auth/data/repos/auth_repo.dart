import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/dio_helper.dart';

class AuthRepo {
  final DioHelper dioHelper;

  AuthRepo(this.dioHelper);

  // دالة إرسال بيانات الدخول واستقبال الـ Token
  Future<Either<Failure, String>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await dioHelper.postData(
        endpoint: ApiConstants.login,
        data: {'username': username, 'password': password},
      );

      // استخراج الـ Token من استجابة السيرفر
      final String token = response.data['token'];
      return Right(token);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}
