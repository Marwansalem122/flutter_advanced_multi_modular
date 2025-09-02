
import 'package:app_settings/provider/app_settings_provider.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AppSettingsProvider,env:[Environment.prod])
class ProdAppSettingsProviderImpl extends AppSettingsProvider{
  @override
  String  getAppLanguage() => 'en'; 
  @override
  String  getAppTheme() => 'dark';

  // Add more methods and properties as needed for your app settings
}

@Injectable(as: AppSettingsProvider,env:[Environment.dev])
class DevAppSettingsProviderImpl extends AppSettingsProvider{
  @override
  String  getAppLanguage() => 'ar'; 
  @override
  String  getAppTheme() => 'light';

  // Add more methods and properties as needed for your app settings
}