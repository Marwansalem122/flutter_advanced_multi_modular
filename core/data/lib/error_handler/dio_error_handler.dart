import 'package:data/error_handler/data_source.dart';
import 'package:data/error_handler/data_source_extension.dart';
import 'package:dio/dio.dart';
import 'package:domain/models/failure.dart';

class ErrorHandler implements Exception {
  late Failure failure;

  ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      failure = handleError(error);
    } else {
      failure = DataSource.defaultError.getFailure();
    }
  }
}

Failure handleError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return DataSource.connectionTimeout.getFailure();

    case DioExceptionType.sendTimeout:
      return DataSource.sendTimeout.getFailure();
    case DioExceptionType.receiveTimeout:
      return DataSource.receiveTimeout.getFailure();

    case DioExceptionType.badCertificate:
      return DataSource.defaultError.getFailure();

    case DioExceptionType.badResponse:
      return DataSource.defaultError.getFailure();

    case DioExceptionType.cancel:
      return DataSource.cancelled.getFailure();

    case DioExceptionType.connectionError:
      return DataSource.noInternetConnection.getFailure();

    default:
      if (error.response != null &&
          error.response!.statusCode != null &&
          error.response!.statusMessage != null) {
        return Failure(
          error.response!.statusCode ?? 0,
          error.response!.statusMessage ?? '',
        );
      } else {
        return DataSource.defaultError.getFailure();
      }
  }
}
