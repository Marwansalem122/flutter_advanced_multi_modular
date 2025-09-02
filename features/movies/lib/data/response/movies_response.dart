import 'package:json_annotation/json_annotation.dart';
import 'package:movies/data/response/movie_response.dart';
part 'movies_response.g.dart';

@JsonSerializable()
class MoviesResponse {
  @JsonKey(name: "movies") 
   List<MovieResponse>? movies;
  MoviesResponse(
    this.movies
  );

  factory MoviesResponse.fromJson(Map<String, dynamic> json) =>
      _$MoviesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MoviesResponseToJson(this);
}
