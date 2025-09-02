import 'package:movies/domain/model/cached_movie.dart';
import 'package:movies/domain/model/movie.dart';

extension CacheToMovieMapper on CachedMovie {
  Movie toMovie() {
    return Movie(
      id: id,
      title: title,
      overview: overview,
      posterPath: posterPath,
      voteAverage: voteAverage,
      releaseDate: releaseDate,
      originalTitle: originalTitle,
    );
  }
}

extension MovieToCacheMapper on Movie {
  CachedMovie toCachedMovie() {
    return CachedMovie(
      id: id,
      title: title,
      overview: overview,
      posterPath: posterPath,
      voteAverage: voteAverage,
      releaseDate: releaseDate,
      originalTitle: originalTitle,
    );
  }
}
