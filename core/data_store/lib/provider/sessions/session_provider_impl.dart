import 'package:data_store/provider/sessions/session_provider.dart';
import 'package:data_store/provider/sessions/session_strings.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

@Injectable(as: SessionProvider, env: [Environment.prod])
class ProSessionProviderImpl extends SessionProvider {
  final SharedPreferences _sharedPreferences;
  ProSessionProviderImpl(this._sharedPreferences);
  @override
  String getClientId() {
    return Uuid().v4(); // Generate a random UUID for the client ID
  }

  @override
  String getAccessToken() {
    return _sharedPreferences.getString(SessionStrings.accessTokenKey) ??
        SessionStrings.empty;
  }

  @override
  void setAccessToken(String accessToken) {
    _sharedPreferences.setString(SessionStrings.accessTokenKey, accessToken);
  }

  @override
  String getRefreshToken() {
    return _sharedPreferences.getString(SessionStrings.refreshTokenKey) ??
        SessionStrings.empty;
  }

  @override
  void setRefreshToken(String refreshToken) {
    _sharedPreferences.setString(SessionStrings.refreshTokenKey, refreshToken);
  }

  @override
  String getUserId() {
    return _sharedPreferences.getString(SessionStrings.userIdKey) ??
        SessionStrings.empty;
  }

  @override
  void setUserId(String userId) {
    _sharedPreferences.setString(SessionStrings.userIdKey, userId);
  }
}

@Injectable(as: SessionProvider, env: [Environment.dev])
class DevSessionProviderImpl extends SessionProvider {
  final SharedPreferences _sharedPreferences;
  DevSessionProviderImpl(this._sharedPreferences);
  @override
  String getClientId() {
    return Uuid().v4(); // Generate a random UUID for the client ID
  }

  @override
  String getAccessToken() {
    return _sharedPreferences.getString(SessionStrings.accessTokenKey) ??
        SessionStrings.empty;
  }

  @override
  void setAccessToken(String accessToken) {
    _sharedPreferences.setString(SessionStrings.accessTokenKey, accessToken);
  }

  @override
  String getRefreshToken() {
    return _sharedPreferences.getString(SessionStrings.refreshTokenKey) ??
        SessionStrings.empty;
  }

  @override
  void setRefreshToken(String refreshToken) {
    _sharedPreferences.setString(SessionStrings.refreshTokenKey, refreshToken);
  }

  @override
  String getUserId() {
    return _sharedPreferences.getString(SessionStrings.userIdKey) ??
        SessionStrings.empty;
  }

  @override
  void setUserId(String userId) {
    _sharedPreferences.setString(SessionStrings.userIdKey, userId);
  }
}
