import 'package:dio/dio.dart';
import 'package:flutter_application_3/models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<Auth> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://notesappapi.runasp.net/api/Auth/register",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );

      return Auth.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }

  static Future<Auth> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://notesappapi.runasp.net/api/Auth/login",
        data: {"email": email, "password": password},
      );

      Auth model = Auth.fromJson(response.data);

      SharedPreferences prefs = await SharedPreferences.getInstance();

      await prefs.setString("token", model.data!["token"]);
      return model;
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }
}
