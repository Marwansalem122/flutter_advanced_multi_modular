import 'package:data/di/data_module_keys.dart';
import 'package:data/factory/dio_factory.dart';
import 'package:data/network/network_info/network_info_impl.dart';
import 'package:data_store/provider/preferences/preferences_provider.dart';
import 'package:data_store/provider/preferences/preferences_provider_impl.dart';
import 'package:data_store/provider/sessions/session_provider.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class DataModule {
   @lazySingleton
  NetworkInfoImpl providerNetworkInfo() => NetworkInfoImpl();
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
  @lazySingleton
  PreferencesProvider preferenceProvider(SharedPreferences prefs) =>
      PreferencesProviderImpl(prefs);
  // todo:check if this is needed
  //  @lazySingleton
  // SessionProvider  sessionProviderImpl(SharedPreferences prefs)=> SessionProvider(prefs);

  // provide base url
  @Named(
    DataModuleKeys.baseUrl,
  ) // This is a placeholder for the actual base URL.
  String provideBaseUrl(PreferencesProvider preferenceProvider) =>
      preferenceProvider.getBaseUrl();

  @Named(DataModuleKeys.accessToken)
  String provideAccessToken(SessionProvider sessionProvider) =>
      sessionProvider.getAccessToken();

  @Named(DataModuleKeys.language)
  String provideLanguage(PreferencesProvider preferenceProvider) =>
      preferenceProvider.getAppLanguage();

  @lazySingleton
  Dio dio(
    @Named(DataModuleKeys.baseUrl) String baseUrl,
    @Named(DataModuleKeys.accessToken) String accessToken,
    @Named(DataModuleKeys.language) String language,
  )  {
    //return 'language'; // This is a placeholder for the actual language.
    final dioFactory = DioFactory(
      accessToken: accessToken,
      baseUrl: baseUrl,
      language: language,
    );
    return dioFactory.getDio();
  }
}
