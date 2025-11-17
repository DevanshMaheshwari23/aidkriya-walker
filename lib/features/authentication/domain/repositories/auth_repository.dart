import 'user_entity.dart';
abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);
  Future<UserEntity> signup(Map<String, dynamic> userData);
}
