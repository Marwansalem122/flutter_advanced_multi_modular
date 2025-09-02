import 'package:dartz/dartz.dart';
import 'package:domain/models/failure.dart';
import 'package:domain/use_case/base_use_case.dart';
import 'package:movies/domain/model/movie.dart';
import 'package:movies/domain/repository/movies_repository.dart';

class MoviesUsecase extends BaseUseCase<String, List<Movie>> {
  final MoviesRepository _repository;

  MoviesUsecase(this._repository);

  @override
  Future<Either<Failure, List<Movie>>> execute(String input) async {
    return await _repository.getMovies();
  }
}
