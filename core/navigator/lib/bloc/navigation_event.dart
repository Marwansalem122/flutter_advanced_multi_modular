import 'package:navigator/navigation_types.dart';

abstract class NavigationEvent {}

class NavigationToMainEvent extends NavigationEvent {}

class NavigationToLoginEvent extends NavigationEvent {}

class NavigationToRegisterEvent extends NavigationEvent {}

class NavigationToForgotPasswordEvent extends NavigationEvent {}

class NavigationToRoute extends NavigationEvent {
  final String routeName;
  final NavigationType navigationType;
  final Map<String, dynamic>? arguments;

  NavigationToRoute(this.routeName, this.navigationType, {this.arguments});
}
