import 'package:dartz/dartz.dart';
import 'package:data/network/api_safe_call.dart';
import 'package:data/network/network_info/network_info.dart';
import 'package:domain/models/failure.dart';
import 'package:movies/data/response/movies_response.dart';
import 'package:movies/data/service/movies_service.dart';
import 'package:movies/data/source/remote/movies_remote_data_source.dart';

class MoviesRemoteDataSourceImpl extends MoviesRemoteDataSource {
  final MoviesService _moviesService;
  final NetworkInfo _networkInfo;
  MoviesRemoteDataSourceImpl(this._moviesService, this._networkInfo);
  @override
  Future<Either<Failure, MoviesResponse>> getMovies() async {
    return safeAPiCall(_networkInfo, () async {
      final response = await _moviesService.getMovies();
      return response.data;
    });
  }
}
