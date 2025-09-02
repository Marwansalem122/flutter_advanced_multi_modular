import 'package:equatable/equatable.dart';
import 'package:presentation/state_render/state_render_type.dart';

class LoginState extends Equatable {
  final String? userNameError;
  final String? passwordError;
  final String? errorMessage;
  final StateRenderType stateRenderType;
  const LoginState({
    this.userNameError,
    this.passwordError,
    this.errorMessage,
    this.stateRenderType = StateRenderType.contentState,
  });
  LoginState copyWith({
    String? userNameError,
    String? passwordError,
    String? errorMessage,
    StateRenderType? renderStateType,
  }) {
    return LoginState(
      userNameError: userNameError ?? this.userNameError,
      passwordError: passwordError ?? this.passwordError,
      errorMessage: errorMessage ?? this.errorMessage,
      stateRenderType: renderStateType ?? stateRenderType,
    );
  }

  @override
  List<Object?> get props => [
    userNameError,
    passwordError,
    errorMessage,
    stateRenderType,
  ];
}

// initial state
class InitialLoginState extends LoginState {
  const InitialLoginState()
    : super(stateRenderType: StateRenderType.contentState);
}

// loading state
class LoadingLoginState extends LoginState {
  const LoadingLoginState()
    : super(stateRenderType: StateRenderType.popUpLoadingState);
}

// invalid input state
class InvalidLoginState extends LoginState {
  @override
  final String? userNameError;
  @override
  final String? passwordError;

  const InvalidLoginState({this.userNameError, this.passwordError})
    : super(
        userNameError: userNameError,
        passwordError: passwordError,
        stateRenderType: StateRenderType.contentState,
      );

  @override
  List<Object?> get props => [userNameError, passwordError];
}

// success state
class SuccessLoginState extends LoginState {
  const SuccessLoginState()
    : super(stateRenderType: StateRenderType.contentState);
}

// error state
class ErrorLoginState extends LoginState {
  @override
  final String errorMessage;

  const ErrorLoginState(this.errorMessage)
    : super(
        errorMessage: errorMessage,
        stateRenderType: StateRenderType.fullScreenErrorState,
      );
}
