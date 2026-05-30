import 'package:dio/dio.dart';
import '../models/login_model.dart';

class AuthRemoteDatasource {
  final Dio dio;

  AuthRemoteDatasource(this.dio);

  Future<LoginModel> login(
    String email,
    String password,
  ) async {

    final response = await dio.post(
      'https://backend.gurubusnepal.com/api/v1/auth/login',
      data: {
        "email": email,
        "password": password,
      },
    );

    return LoginModel.fromJson(response.data);
  }
}