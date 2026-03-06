import 'package:dio/dio.dart';
import 'package:todo_app/core/secrets/app_secrets.dart';

class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://parseapi.back4app.com',
      headers: {
        "X-Parse-Application-Id": AppSecrets.appId,
        "X-Parse-REST-API-Key": AppSecrets.apiKey,
        "Content-Type": "application/json",
      },
    ),
  )..interceptors.add(LogInterceptor(request: true, responseBody: true));
  static Dio get instance => _dio;
}
