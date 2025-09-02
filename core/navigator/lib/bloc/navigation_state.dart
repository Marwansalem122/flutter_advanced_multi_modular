import 'package:navigator/navigation_types.dart';

class NavigationState {
  final String routeName;
  final Map<String, dynamic>? arguments;
  final NavigationType navigationType;
  NavigationState(this.routeName, this.navigationType, {this.arguments});

}