import '../repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class SignupUseCase {
  final AuthRepository repository;
  SignupUseCase(this.repository);
  Future<UserEntity> call(Map<String, dynamic> userData) => repository.signup(userData);
}
