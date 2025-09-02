import 'package:data/error_handler/data_source.dart';
import 'package:data/error_handler/response_code.dart';
import 'package:data/error_handler/response_message.dart';
import 'package:domain/models/failure.dart';

extension DataSourceErrorHandlerExtension on DataSource {
  Failure getFailure()  {
    switch (this) {
      case DataSource.success:
        return Failure(ResponseCode.success, ResponseMessage.ok);
      case DataSource.noContent:
        return Failure(ResponseCode.noContent, ResponseMessage.noContent);
      case DataSource.badRequest:
        return Failure(ResponseCode.badRequest, ResponseMessage.badRequest);
      case DataSource.unauthorized:
        return Failure(ResponseCode.unauthorized, ResponseMessage.unauthorized);
      case DataSource.forbidden:
        return Failure(ResponseCode.forbidden, ResponseMessage.forbidden);
      case DataSource.notFound:
        return Failure(ResponseCode.notFound, ResponseMessage.notFound);
      case DataSource.conflict:
        return Failure(ResponseCode.conflict, ResponseMessage.conflict);
      case DataSource.internalServerError:
        return Failure(
          ResponseCode.internalServerError,
          ResponseMessage.internalServerError,
        );
      case DataSource.serviceUnavailable:
        return Failure(
          ResponseCode.serviceUnavailable,
          ResponseMessage.serviceUnavailable,
        );
      case DataSource.unknownError:
        return Failure(ResponseCode.unknownError, ResponseMessage.unknownError);
      case DataSource.invalidFormat:
        return Failure(
          ResponseCode.invalidFormat,
          ResponseMessage.invalidFormat,
        );
      case DataSource.defaultError:
        return Failure(ResponseCode.defaultError, ResponseMessage.defaultError);
      case DataSource.cacheError:
        return Failure(ResponseCode.cacheError, ResponseMessage.cacheError);
      case DataSource.cancelled:
        return Failure(ResponseCode.cancelled, ResponseMessage.cancel);
      case DataSource.receiveTimeout:
        return Failure(
          ResponseCode.receiveTimeout,
          ResponseMessage.receiveTimeout,
        );
      case DataSource.sendTimeout:
        return Failure(ResponseCode.sendTimeout, ResponseMessage.sendTimeout);
      case DataSource.connectionTimeout:
        return Failure(
          ResponseCode.connectionTimeout,
          ResponseMessage.connectionTimeout,
        );
      case DataSource.noInternetConnection:
        return Failure(
          ResponseCode.noInternetConnection,
          ResponseMessage.noInternetConnection,
        );
      case DataSource.unknown:
        return Failure(ResponseCode.unknown, ResponseMessage.unknownError);
    }
  }
}
