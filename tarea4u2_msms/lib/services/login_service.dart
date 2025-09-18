import 'package:dio/dio.dart';
import '../models/user_model.dart';

class LoginService {
  static final Dio _dio = Dio();

  static void initialize(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }

  static Future<User?> login(String username, String password) async {
    try {
      final Response response = await _dio.post(
        '/login.php',
        data: {'username': username, 'password': password},
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      final data = response.data;
      print('Respuesta login: $data');

      if (data is Map && (data['success'] == true || data['success'] == 1)) {
        final userJson = data['user'];
        if (userJson is Map<String, dynamic>) {
          return User.fromJson(Map<String, dynamic>.from(userJson));
        }
      } else {
        throw data['message'] ?? 'Error en el login';
      }
    } on DioException catch (e) {
      throw 'Error de conexión: ${e.message}';
    } catch (e) {
      throw 'Error: $e';
    }
    return null;
  }

  static Future<bool> register(User user, String password) async {
    try {
      final Response response = await _dio.post(
        '/register.php',
        data: {...user.toJson(), 'password': password},
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      final data = response.data;
      print('Respuesta registro: $data');

      if (data is Map) {
        return data['success'] == true || data['success'] == 1;
      }
      return false;
    } on DioException catch (e) {
      throw 'Error de conexión: ${e.message}';
    } catch (e) {
      throw 'Error: $e';
    }
  }
}
