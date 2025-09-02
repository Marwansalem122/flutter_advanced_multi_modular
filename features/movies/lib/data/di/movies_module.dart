import 'package:data/network/network_info/network_info.dart';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:movies/data/source/cache/movies_local_data_source.dart';
import 'package:movies/data/source/cache/movies_local_data_source_impl.dart';
import 'package:movies/data/source/remote/movies_remote_data_source.dart';
import 'package:movies/data/source/remote/movies_remote_data_source_impl.dart';
import 'package:movies/data/repository/movies_repository_impl.dart';
import 'package:movies/data/service/movies_service.dart';
import 'package:movies/data/usecase/movies_usecase.dart';
import 'package:movies/domain/model/cached_movie.dart';
import 'package:movies/domain/repository/movies_repository.dart';

@module
abstract class MoviesModule {
  @preResolve
  Future<Box<dynamic>> providerMoviesCacheBox() async {
    Hive.registerAdapter(CachedMovieAdapter());
    return await Hive.openBox('movies_Box');
  }

  @lazySingleton
  MoviesService providerMoviesService(Dio dio) => MoviesService(dio);

  @lazySingleton
  MoviesRemoteDataSource providerMoviesRemoteDataSource(
    MoviesService moviesService,
    NetworkInfo networkInfo,
  ) => MoviesRemoteDataSourceImpl(moviesService, networkInfo);

  @lazySingleton
  MoviesLocalDataSource providerMoviesCacheDataSource(Box<dynamic> box) =>
      MoviesLocalDataSourceImpl(box);

  @lazySingleton
  MoviesRepository providerMoviesRepository(
    MoviesRemoteDataSource moviesRemoteDataSource,
    MoviesLocalDataSource moviesLocalDataSource,
  ) => MoviesRepositoryImpl(moviesRemoteDataSource, moviesLocalDataSource);
  @lazySingleton
  MoviesUsecase providerLoginUseCase(MoviesRepository moviesRepository) {
    return MoviesUsecase(moviesRepository);
  }
}
