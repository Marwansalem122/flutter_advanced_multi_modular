import 'package:app_settings/provider/app_settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_multi_modular/di/injection.dart';
import 'package:login/presentation/login_screen.dart';

class FlutterAdvancedApp extends StatelessWidget {
  FlutterAdvancedApp({super.key});
  final AppSettingsProvider appSettingsProvider = getIt<AppSettingsProvider>();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
  body: Builder(
    builder: (context) => Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'App Settings Language: ${appSettingsProvider.getAppLanguage()}',
          ),
          Text('App Settings Theme: ${appSettingsProvider.getAppTheme()}'),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LoginScreen(),
                ),
              );
            },
            child: const Text('Login'),
          ),
        ],
      ),
    ),
  ),
),

    );
  }
}
