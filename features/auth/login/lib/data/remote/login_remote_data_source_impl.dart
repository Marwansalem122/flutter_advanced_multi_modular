import 'package:dartz/dartz.dart';
import 'package:data/network/api_safe_call.dart';
import 'package:data/network/network_info/network_info.dart';
import 'package:domain/models/failure.dart';
import 'package:login/data/remote/login_remote_data_source.dart';
import 'package:login/data/request/login_request.dart';
import 'package:login/data/response/login_response.dart';
import 'package:login/data/services/login_service.dart';

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  final LoginService _loginService;
  final NetworkInfo _networkInfo;
  LoginRemoteDataSourceImpl(this._loginService, this._networkInfo);
  @override
  Future<Either<Failure, LoginResponse>> login(
    LoginRequest loginRequest,
  ) async {
    return safeAPiCall(_networkInfo, () async {
      final response = await _loginService.login(
        email: loginRequest.email,
        password: loginRequest.password,
      );
      return response.data;
    });
  }
}
