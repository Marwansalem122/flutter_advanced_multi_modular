import 'package:dartz/dartz.dart';
import 'package:data/error_handler/data_source.dart';
import 'package:data/error_handler/data_source_extension.dart';
import 'package:data/error_handler/dio_error_handler.dart';
import 'package:data/network/network_info/network_info.dart';

import 'package:domain/models/failure.dart';

Future<Either<Failure, T>> safeAPiCall<T>(
  NetworkInfo networkInfo,
  Future<T> Function() apiCall,
) async {
  if (!await networkInfo.isConnected) {
    return Left(DataSource.noInternetConnection.getFailure());
  } else {
    try {
      final response = await apiCall();
      return Right(response);
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }
}
