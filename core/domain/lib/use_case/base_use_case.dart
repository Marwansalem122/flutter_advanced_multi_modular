
import 'package:dartz/dartz.dart';
import 'package:domain/models/failure.dart';

abstract class BaseUseCase<In, Out> {
  /// Executes the use case with the provided parameters.
  ///
  /// Returns a Future that resolves to the result of the use case.
  Future<Either<Failure,Out>> execute(In input);
}