import 'package:dartz/dartz.dart';
import 'package:domain/models/failure.dart';
import 'package:movies/data/source/cache/movies_local_data_source.dart';
import 'package:movies/data/source/remote/movies_remote_data_source.dart';
import 'package:movies/domain/mapper/cached_maapper.dart';
import 'package:movies/domain/mapper/movies_mapper.dart';
import 'package:movies/domain/model/movie.dart';
import 'package:movies/domain/repository/movies_repository.dart';

class MoviesRepositoryImpl extends MoviesRepository {
  final MoviesRemoteDataSource _remoteDataSource;
  final MoviesLocalDataSource _localDataSource;

  MoviesRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Either<Failure, List<Movie>>> getMovies() async {
    if (await _localDataSource.hasValidCache()) {
      final cachedMovies = await _localDataSource.getMovies();
      return Right(cachedMovies.map((e) => e.toMovie()).toList());
    } else {
      final result = await _remoteDataSource.getMovies();
      return await result.fold((failure) => Left(failure), (
        moviesResponse,
      ) async {
        await _localDataSource.cacheMovies(
          moviesResponse.movies!
              .map((movie) => movie.toDomain().toCachedMovie())
              .toList(),
        );
        return Right(moviesResponse.toDomain());
      });
    }
  }
}
