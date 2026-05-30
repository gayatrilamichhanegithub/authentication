import 'package:api_login/features/auth/domain/entities/login_entity.dart';

 
abstract class AuthRepository {
  Future<LoginEntity> login(
    String email,
    String password,
  );
}