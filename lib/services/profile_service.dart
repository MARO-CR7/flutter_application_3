import 'package:dio/dio.dart';
import 'package:flutter_application_3/models/profile_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileService {
  static Dio dio = Dio();

  static Future<Profile> getProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    Response response = await dio.get(
      "https://notesappapi.runasp.net/api/Profile",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    return Profile.fromJson(response.data);
  }

  static Future<Profile> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    Response response = await dio.put(
      "https://notesappapi.runasp.net/api/Profile",
      data: {"name": name, "email": email, "phone": phone},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    return Profile.fromJson(response.data);
  }
}
