import '../datasources/auth_remote_datasource.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remote;
  AuthRepositoryImpl(this.remote);
  @override
  Future<UserEntity> login(String email, String password) async => await remote.login(email, password);
  @override
  Future<UserEntity> signup(Map<String, dynamic> userData) async => await remote.signup(userData);
}
