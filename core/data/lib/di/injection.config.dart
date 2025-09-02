// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:data/di/data_module.dart' as _i202;
import 'package:data/network/network_info/network_info.dart' as _i911;
import 'package:data/network/network_info/network_info_impl.dart' as _i868;
import 'package:data_store/provider/preferences/preferences_provider.dart'
    as _i943;
import 'package:data_store/provider/sessions/session_provider.dart' as _i143;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dataModule = _$DataModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => dataModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i943.PreferencesProvider>(
      () => dataModule.preferenceProvider(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i911.NetworkInfo>(() => _i868.NetworkInfoImpl());
    gh.factory<String>(
      () => dataModule.provideBaseUrl(gh<_i943.PreferencesProvider>()),
      instanceName: 'BaseUrl',
    );
    gh.factory<String>(
      () => dataModule.provideLanguage(gh<_i943.PreferencesProvider>()),
      instanceName: 'Language',
    );
    gh.factory<String>(
      () => dataModule.provideAccessToken(gh<_i143.SessionProvider>()),
      instanceName: 'AccessToken',
    );
    gh.lazySingleton<_i361.Dio>(
      () => dataModule.dio(
        gh<String>(instanceName: 'BaseUrl'),
        gh<String>(instanceName: 'AccessToken'),
        gh<String>(instanceName: 'Language'),
      ),
    );
    return this;
  }
}

class _$DataModule extends _i202.DataModule {}
