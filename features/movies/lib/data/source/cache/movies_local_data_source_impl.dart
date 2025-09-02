import 'package:hive/hive.dart';
import 'package:movies/data/source/cache/movies_local_data_source.dart';
import 'package:movies/domain/mapper/cached_maapper.dart';
import 'package:movies/domain/model/cached_movie.dart';

class MoviesLocalDataSourceImpl implements MoviesLocalDataSource {
  final Box _box;
  static const String _moviesCacheKey = 'movies_cache_key';
  static const String _cacheExpiryKey = 'cache_expiry_key';
  static const _cacheExpiryInSeconds = 600;

  MoviesLocalDataSourceImpl(this._box);
  @override
  Future<List<CachedMovie>> getMovies() async {
    return _box
        .get(_moviesCacheKey, defaultValue: <CachedMovie>[])
        .map((e) => e as CachedMovie)
        .toList();
  }

  @override
  Future<void> cacheMovies(List<CachedMovie> movies) async {
    await _box.put(_moviesCacheKey, movies);
    final expiryDate = DateTime.now()
        .add(const Duration(seconds: _cacheExpiryInSeconds))
        .toIso8601String();
    await _box.put(_cacheExpiryKey, expiryDate);
  }

  @override
  Future<bool> hasValidCache() async {
    final expiryDateTime = _box.get(_cacheExpiryKey);
    if (expiryDateTime == null) {
      return false;
    }
    final cacheExpiryDate = DateTime.parse(expiryDateTime);
    return DateTime.now().isBefore(cacheExpiryDate);
  }
}
