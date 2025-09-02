import 'package:dartz/dartz.dart';
import 'package:domain/models/failure.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_advanced_multi_modular/di/injection.dart';
import 'package:login/data/request/login_request.dart';
import 'package:login/domain/models/login_model.dart';
import 'package:login/domain/use_case/login_use_case.dart';

/// A Calculator.
class Calculator {
  /// Returns [value] plus 1.
  int addOne(int value) => value + 1;
}

void doLogin() async {
  final LoginUseCase loginUseCase = getIt<LoginUseCase>();
  final LoginRequest loginRequest = LoginRequest(
    email: "email",
    password: "password",
  );
  final result = await loginUseCase.execute(loginRequest);
  result.fold(
    (failure) => debugPrint("login Failure : ${failure.message}"),
    (loginModel) => debugPrint(loginModel.toString()),
  );
}
