import 'package:flutter/material.dart';
import 'package:flutter_advanced_multi_modular/di/injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/domain/use_case/login_use_case.dart';
import 'package:login/presentation/bloc/login_bloc.dart';
import 'package:login/presentation/bloc/login_event.dart';
import 'package:login/presentation/bloc/login_state.dart';
import 'package:login/presentation/widgets/custom_text_field.dart';
import 'package:navigator/bloc/navigation_event.dart';
import 'package:navigator/navigation_routes.dart';
import 'package:navigator/navigation_types.dart';
import 'package:presentation/state_render/state_render.dart';
import 'package:presentation/state_render/state_render_type.dart';
import 'package:navigator/bloc/navigation_bloc.dart';

class LoginScreen extends StatelessWidget {
  final LoginUseCase _loginUseCase = getIt<LoginUseCase>();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: BlocProvider(
        create: (context) => LoginBloc(_loginUseCase),
        child: BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            final bloc = context.read<LoginBloc>();
            if (state is SuccessLoginState) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _navigateToHomeScreen(context);
              });
              return SizedBox.shrink();
            }
            return Stack(
              children: [
                _buildMainScreenContent(bloc, state),
                _buildStateRender(context, state, bloc),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildMainScreenContent(LoginBloc bloc, LoginState state) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            controller: bloc.userNameController,
            onChanged: (value) {
              bloc.add(UserNameChanged(value!));
              return null;
            },
            keyboardType: TextInputType.emailAddress,
            hintText: "Username",
            obscureText: false,
            errorText: state is InvalidLoginState ? state.userNameError : null,
            maxLines: 1,
            readOnly: false,
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: bloc.passwordController,
            onChanged: (value) {
              bloc.add(PasswordChanged(value!));
              return null;
            },
            keyboardType: TextInputType.visiblePassword,
            hintText: "Password",
            obscureText: true,
            errorText: state is InvalidLoginState ? state.passwordError : null,
            maxLines: 1,
            readOnly: false,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              bloc.add(LoginButtonPressed(bloc.userName, bloc.password));
            },
            child: const Text("Login"),
          ),
        ],
      ),
    );
  }

  Widget _buildStateRender(
    BuildContext context,
    LoginState state,
    LoginBloc bloc,
  ) {
    if (state.stateRenderType == StateRenderType.contentState) {
      return SizedBox.shrink();
    }

    return StateRender(
      stateRenderType: state.stateRenderType,
      message: state is ErrorLoginState ? state.errorMessage : "",
      retryActionFunction: () {
        bloc.add(LoginButtonPressed(bloc.userName, bloc.password));
      },
    );
  }

  void _navigateToHomeScreen(BuildContext context) {
    // context.read<NavigationBloc>().add(NavigationToHomeEvent());
    context.read<NavigationBloc>().add(
      NavigationToRoute(NavigationRoutes.main, NavigationType.push),
    );
  }
}
