import 'package:flutter/material.dart';
import 'package:flutter_advanced_multi_modular/di/injection.dart';
import 'package:injectable/injectable.dart';
import 'package:navigator/navigation_module.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies(Environment.prod);
  runApp(NavigationModule());
}
