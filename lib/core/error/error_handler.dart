import 'package:dio/dio.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:fpdart/fpdart.dart';

typedef ResultFuture<T> = Future<Either<Failure, T>>;

/// لف أي نداء API فيها، وبترجعلك Either: يا Failure يا البيانات.
Future<Either<Failure, T>> safeCall<T>(Future<T> Function() call) async {
  try {
    return Right(await call());
  } on DioException catch (e) {
    return Left(ErrorHandler.fromDio(e));
  } on Object catch (_) {
    return const Left(UnknownFailure());
  }
}

abstract final class ErrorHandler {
  static Failure fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        {
          final code = e.response?.statusCode;
          final message = _extractMessage(e.response?.data);
          if (code == 401) {
            return message == null ? const UnauthorizedFailure() : UnauthorizedFailure(message);
          }
          return ServerFailure(message ?? 'صار خطأ بالسيرفر', statusCode: code);
        }
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return const UnknownFailure();
    }
  }

  static String? _extractMessage(Object? data) {
    if (data is Map && data['message'] is String) return data['message'] as String;
    return null;
  }
}
