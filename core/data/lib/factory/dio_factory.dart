import 'package:data/constants/constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioFactory {
  final String baseUrl;
  final String accessToken;
  final String language;
  DioFactory({
    required this.baseUrl,
    required this.accessToken,
    required this.language,
  });

  Dio getDio()  {
    Map<String, dynamic>? headers = {
      contentType: applicationJson,
      accept: applicationJson,
      authorization: 'Bearer $accessToken',
      defaultLanguage: language,
      clientId: 'YOUR_CLIENT_ID', // todo: replace with actual client ID
    };

    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: headers,
      ),
    );

    // add logger in debug mode only
    if (!kReleaseMode) {
      dio.interceptors.add(
        LogInterceptor(
          request: true,
          responseBody: true,
          requestBody: true,
          error: true,
          requestHeader: true,
          responseHeader: true,
        ),
      );
    }
    return dio;
  }
}
