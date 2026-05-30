import 'package:api_login/core/utils/applog.dart';
import 'package:dio/dio.dart';
import '../models/login_model.dart';

class AuthRemoteDatasource {
  final Dio dio;

  AuthRemoteDatasource(this.dio);

  Future<LoginModel> login(String email, String password) async {
    AppLogger.info("LOGIN API CALLED", tag: "AUTH_DS");

    AppLogger.debug("Request -> email: $email", tag: "AUTH_DS");

    try {
      final response = await dio.post(
        'https://backend.gurubusnepal.com/api/v1/auth/login',
        data: {"email": email, "password": password},
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );

      AppLogger.info("LOGIN SUCCESS", tag: "AUTH_DS");

      AppLogger.debug("Response -> ${response.data}", tag: "AUTH_DS");

      return LoginModel.fromJson(response.data);
    } on DioException catch (e) {
      AppLogger.error(
        "LOGIN FAILED (DioException)",
        tag: "AUTH_DS",
        error: e.response?.data,
        stackTrace: e.stackTrace,
      );
      rethrow;
    } catch (e, st) {
      AppLogger.error(
        "LOGIN FAILED (Unknown Error)",
        tag: "AUTH_DS",
        error: e,
        stackTrace: st,
      );
      rethrow;
    }
  }
}
