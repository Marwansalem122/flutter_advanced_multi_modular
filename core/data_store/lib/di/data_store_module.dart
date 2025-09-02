import 'package:data_store/provider/preferences/preferences_provider.dart';
import 'package:data_store/provider/preferences/preferences_provider_impl.dart';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class DataStoreModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
  @lazySingleton
  PreferencesProvider preferenceProvider(SharedPreferences prefs) =>
      PreferencesProviderImpl(prefs);
}
