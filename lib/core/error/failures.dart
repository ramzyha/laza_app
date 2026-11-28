import 'package:dio/dio.dart';

// كلاس أب مجرد يمثل أي فشل يحدث في التطبيق
abstract class Failure {
  final String errMessage;
  const Failure(this.errMessage);
}

// كلاس متخصص في أخطاء السيرفر والإنترنت
class ServerFailure extends Failure {
  ServerFailure(super.errMessage);

  // دالة مصنعية (Factory) تستقبل خطأ Dio وتحلله
  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure('انتهت مهلة الاتصال بالخادم، حاول مرة أخرى.');
      case DioExceptionType.sendTimeout:
        return ServerFailure('انتهت مهلة إرسال البيانات إلى الخادم.');
      case DioExceptionType.receiveTimeout:
        return ServerFailure('انتهت مهلة استقبال البيانات من الخادم.');
      case DioExceptionType.transformTimeout:
        return ServerFailure('انتهت مهلة معالجة البيانات، حاول مرة أخرى.');
      case DioExceptionType.badCertificate:
        return ServerFailure('شهادة الأمان غير صالحة.');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioException.response?.statusCode,
          dioException.response?.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure('تم إلغاء الطلب إلى الخادم.');
      case DioExceptionType.connectionError:
        return ServerFailure('لا يوجد اتصال بالإنترنت، تحقق من الشبكة.');
      case DioExceptionType.unknown:
        return ServerFailure('حدث خطأ غير متوقع، يرجى المحاولة لاحقاً.');
    }
  }

  // دالة مساعدة لتحليل أكواد أخطاء HTTP الشهيرة (404, 500, إلخ)
  factory ServerFailure.fromResponse(int? statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure('بيانات الدخول غير صحيحة أو غير مصرح لك بالوصول.');
    } else if (statusCode == 404) {
      return ServerFailure('الطلب غير موجود، يرجى التحقق من الرابط.');
    } else if (statusCode == 500) {
      return ServerFailure('خطأ داخلي في الخادم، حاول في وقت لاحق.');
    } else {
      return ServerFailure('حدث خطأ ما، رمز الحالة: $statusCode');
    }
  }
}
