import 'package:api_login/features/auth/data/repository/auth_repository_imp.dart';

import '../entities/login_entity.dart';

class LoginUsecase {

  final AuthRepository repository;

  LoginUsecase(this.repository);

  Future<LoginEntity> call(
    String email,
    String password,
  ) async {

    return await repository.login(
      email,
      password,
    );
  }
}