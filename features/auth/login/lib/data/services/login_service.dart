import 'package:dio/dio.dart';
import 'package:login/data/response/login_response.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'login_service.g.dart';


const String baseUrl = 'https://app.mockfly.dev/68823b2cb7486f001cca5886/customers/login';

@RestApi(baseUrl: baseUrl)
abstract class LoginService {
  factory LoginService(Dio dio,{ String baseUrl,ParseErrorLogger errorLogger}) = _LoginService;


  @POST('/customers/login')
  Future<HttpResponse<LoginResponse>> login({
    @Field('email')required String email,
    @Field('password') required String password,
  });


}