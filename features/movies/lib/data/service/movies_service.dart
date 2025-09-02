import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:movies/data/response/movies_response.dart';
part 'movies_service.g.dart';


const String baseUrl = 'https://app.mockfly.dev/68823b2cb7486f001cca5886/customers/login';

@RestApi(baseUrl: baseUrl)
abstract class MoviesService {
  factory MoviesService(Dio dio,{ String baseUrl,ParseErrorLogger errorLogger}) = _MoviesService;


  @GET('/entertainment/movies')
  Future<HttpResponse<MoviesResponse>> getMovies();


}