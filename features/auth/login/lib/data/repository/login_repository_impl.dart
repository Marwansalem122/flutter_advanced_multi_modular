import 'package:dartz/dartz.dart';
import 'package:domain/models/failure.dart';
import 'package:login/data/mapper/login_mapper.dart';
import 'package:login/data/remote/login_remote_data_source.dart';
import 'package:login/data/request/login_request.dart';
import 'package:login/domain/models/login_model.dart';
import 'package:login/domain/repository/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource _loginRemoteDataSource;
  LoginRepositoryImpl(this._loginRemoteDataSource);
  @override
  Future<Either<Failure, LoginModel>> login(LoginRequest loginRequest) async {
    final result = await _loginRemoteDataSource.login(loginRequest);
    return result.fold(
      (failure) => Left(failure),
      (response) => Right(response.toDomain()),
    );
  }
}
