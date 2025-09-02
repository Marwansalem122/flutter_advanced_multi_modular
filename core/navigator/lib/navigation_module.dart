import 'package:flutter/material.dart';
import 'package:flutter_advanced_multi_modular/di/injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/domain/use_case/login_use_case.dart';
import 'package:login/presentation/bloc/login_bloc.dart';
import 'package:login/presentation/login_screen.dart';
import 'package:main/bloc/main_bloc.dart';
import 'package:movies/data/usecase/movies_usecase.dart';
import 'package:movies/presentation/bloc/movies_bloc.dart';
import 'package:navigator/bloc/navigation_bloc.dart';
import 'package:navigator/bloc/navigation_state.dart';
import 'package:navigator/navigation_routes.dart';
import 'package:navigator/navigation_types.dart';
import 'package:main/home_Screen.dart';

class NavigationModule extends StatelessWidget {
  const NavigationModule({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavigationBloc>(create: (_) => NavigationBloc()),
        BlocProvider<LoginBloc>(
          create: (_) => LoginBloc(getIt<LoginUseCase>()),
        ),
        BlocProvider<MainScreenBloc>(create: (_) => MainScreenBloc()),
        BlocProvider<MoviesBloc>(
          create: (_) => MoviesBloc(getIt<MoviesUsecase>()),
        ),
      ],
      child: MaterialApp(
        routes: {
          NavigationRoutes.main: (context) => HomeScreen(),
          NavigationRoutes.login: (context) => LoginScreen(),
          // NavigationRoutes.register: (context) => RegisterScreen(),
          // NavigationRoutes.forgotPassword: (context) => ForgotPasswordScreen(),
          // NavigationRoutes.main: (context) => MainScreen(),
        },
        home: BlocListener<NavigationBloc, NavigationState>(
          listener: (context, state) {
            if (state.routeName.isNotEmpty) {
              if (state.navigationType == NavigationType.replace) {
                Navigator.of(context).pushReplacementNamed(state.routeName);
              } else if (state.navigationType == NavigationType.push) {
                Navigator.of(context).pushNamed(state.routeName);
              } else {
                Navigator.of(context, rootNavigator: true).pop(true);
              }
            }
          },

          child: LoginScreen(),
        ),
      ),
    );
  }
}
