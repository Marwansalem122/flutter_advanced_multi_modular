import 'package:data_store/provider/preferences/pref_strings.dart';
import 'package:data_store/provider/preferences/preferences_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferencesProviderImpl implements PreferencesProvider {
  final SharedPreferences _sharedPreferences;
  PreferencesProviderImpl(this._sharedPreferences);
  @override
  String getAppLanguage() {
    return _sharedPreferences.getString(PrefStrings.appLanguageKey) ??
        PrefStrings.appLanguageDefault; // Default to 'en'
  }

  @override
  void setAppLanguage(String language) {
    _sharedPreferences.setString(PrefStrings.appLanguageKey, language);
  }

  @override
  String getBaseUrl() {
    return _sharedPreferences.getString(PrefStrings.baseUrlKey) ??
        PrefStrings.baseUrlDefault; // Default to the specified base URL
  }

  @override
  void setBaseUrl(String url) {
    _sharedPreferences.setString(PrefStrings.baseUrlKey, url);
  }
}
