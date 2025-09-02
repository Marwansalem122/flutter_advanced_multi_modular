
import 'package:dartz/dartz.dart';
import 'package:domain/models/failure.dart';
import 'package:domain/use_case/base_use_case.dart';
import 'package:login/data/request/login_request.dart';
import 'package:login/domain/models/login_model.dart';
import 'package:login/domain/repository/login_repository.dart';

class LoginUseCase  implements BaseUseCase<LoginRequest, LoginModel> {
  final LoginRepository _loginRepository;

  LoginUseCase(this._loginRepository);

  @override
  Future<Either<Failure, LoginModel>> execute(LoginRequest input) async{
   return _loginRepository.login(input);
  }
}