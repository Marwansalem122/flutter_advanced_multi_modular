import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/data/request/login_request.dart';
import 'package:login/domain/use_case/login_use_case.dart';
import 'package:login/presentation/bloc/login_event.dart';
import 'package:login/presentation/bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;
   final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  // final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  // final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();
  // final GlobalKey<FormState> resetPasswordFormKey = GlobalKey<FormState>();
  String get userName => userNameController.text.trim();
  String get email => emailController.text.trim();
  String get password => passwordController.text.trim();
  LoginBloc(this.loginUseCase) : super(InitialLoginState()) {
    // handel UserName user Changed
    on<UserNameChanged>(_onUserNameChanged);
    // handle Password user Changed
    on<PasswordChanged>(_onPasswordChanged);
    // handle Login Button Pressed
    on<LoginButtonPressed>(_onLoginButtonPressed);
  }
  void _onUserNameChanged(UserNameChanged event, Emitter<LoginState> emit) {
    final userNameError = userNameValidation(event.userName);
    emit(
      InvalidLoginState(
        userNameError: userNameError,
        passwordError: (state is InvalidLoginState)
            ? state.passwordError
            : null,
      ),
    );
  }

  void _onPasswordChanged(PasswordChanged event, Emitter<LoginState> emit) {
    final passwordError = passwordValidation(event.password);
    emit(
      InvalidLoginState(
        userNameError: (state is InvalidLoginState)
            ? state.userNameError
            : null,
        passwordError: passwordError,
      ),
    );
  }

  void _onLoginButtonPressed(
    LoginButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    final userNameError = userNameValidation(event.userName);
    final passwordError = passwordValidation(event.password);
    if (userNameError == null && passwordError == null) {
      // it's safe to call Login Api
      emit(LoadingLoginState());
      final loginRequest = LoginRequest(
        email: "marwansalem@gmail.com",
        password: "event.password",
      );
      final result = await loginUseCase.execute(loginRequest);
      result.fold(
        (error) {
          emit(ErrorLoginState(error.message));
          debugPrint('Error: ${error.message}');
        },
        (success) {
          emit(SuccessLoginState());
          debugPrint(
            'Login successful: ${success.toString()}',
          ); // Assuming success has a message
        },
      );
    } else {
      //it's invalid input
      emit(
        InvalidLoginState(
          userNameError: userNameError,
          passwordError: passwordError,
        ),
      );
    }
  }

  String? userNameValidation(String userName) {
    if (userName.isEmpty) {
      return 'User name cannot be empty';
    } else if (userName.length < 3) {
      return 'User name must be at least 3 characters';
    }
    return null;
  }

  String? passwordValidation(String password) {
    if (password.isEmpty) {
      return 'Password cannot be empty';
    } else if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }
}
