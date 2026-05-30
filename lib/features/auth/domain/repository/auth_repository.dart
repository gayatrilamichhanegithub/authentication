import 'package:api_login/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:api_login/features/auth/data/repository/auth_repository_imp.dart';

import '../../domain/entities/login_entity.dart';
 
class AuthRepositoryImpl implements AuthRepository {

  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<LoginEntity> login(
    String email,
    String password,
  ) async {

    return await remoteDatasource.login(
      email,
      password,
    );
  }
}