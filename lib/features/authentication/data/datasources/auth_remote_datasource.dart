import '../../../core/network/dio_client.dart';
import '../models/user_model.dart';
class AuthRemoteDatasource {
  final _dio = DioClient().dio;
  Future<UserModel> login(String email, String password) async {
    final response = await _dio.post('/auth/login', data: {
      'email': email, 'password': password
    });
    return UserModel.fromJson(response.data);
  }
  Future<UserModel> signup(Map<String, dynamic> userData) async {
    final response = await _dio.post('/auth/register', data: userData);
    return UserModel.fromJson(response.data);
  }
}
