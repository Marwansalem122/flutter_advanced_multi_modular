import 'package:hive/hive.dart';
part 'cached_movie.g.dart';

@HiveType(typeId: 1)
class CachedMovie {
  @HiveField(0)
  String id;
  @HiveField(1)
  String overview;
  @HiveField(2)
  String releaseDate;
  @HiveField(3)
  String voteAverage;
  @HiveField(4)
  String title;
  @HiveField(5)
  String posterPath;
  @HiveField(6)
  String originalTitle;
  CachedMovie({
    required this.title,
    required this.overview,
    required this.releaseDate,
    required this.voteAverage,
    required this.id,
    required this.posterPath,
    required this.originalTitle,
  });
}
