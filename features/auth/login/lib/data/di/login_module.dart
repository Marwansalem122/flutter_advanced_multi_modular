import 'package:data/network/network_info/network_info.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:login/data/remote/login_remote_data_source.dart';
import 'package:login/data/remote/login_remote_data_source_impl.dart';
import 'package:login/data/repository/login_repository_impl.dart';
import 'package:login/data/services/login_service.dart';
import 'package:login/domain/repository/login_repository.dart';
import 'package:login/domain/use_case/login_use_case.dart';

@module
abstract class LoginModule {
  @lazySingleton
  LoginService providerLoginService(Dio dio) {
    return LoginService(dio);
  }

 
  @lazySingleton
  LoginRemoteDataSource providerLoginRemoteDataSource(
    LoginService loginService,
    NetworkInfo networkInfo,
  ) => LoginRemoteDataSourceImpl(loginService, networkInfo);

  @lazySingleton
  LoginRepository providerLoginRepository(
    LoginRemoteDataSource loginRemoteDataSource,
  ) => LoginRepositoryImpl(loginRemoteDataSource);
  @lazySingleton
  LoginUseCase providerLoginUseCase(LoginRepository loginRepository) {
    return LoginUseCase(loginRepository);
  }
}
