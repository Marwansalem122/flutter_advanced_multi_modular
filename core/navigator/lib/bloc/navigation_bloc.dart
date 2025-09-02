import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigator/bloc/navigation_state.dart';
import 'package:navigator/bloc/navigation_event.dart';
import 'package:navigator/navigation_types.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc() : super(NavigationState('/', NavigationType.push)) {
    on<NavigationToMainEvent>((event, emit) {
      emit(NavigationState('/', NavigationType.replace));
    });

    on<NavigationToLoginEvent>((event, emit) {
      emit(NavigationState('/login', NavigationType.push));
    });

    on<NavigationToRegisterEvent>((event, emit) {
      emit(NavigationState('/register', NavigationType.push));
    });

    on<NavigationToForgotPasswordEvent>((event, emit) {
      emit(NavigationState('/forgot-password', NavigationType.push));
    });

    on<NavigationToRoute>((event, emit) {
      emit(
        NavigationState(
          event.routeName,
          event.navigationType,
          arguments: event.arguments,
        ),
      );
    });
  }
}
