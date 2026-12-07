import 'package:dio/dio.dart';
import 'package:flutter_application_3/models/note_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NoteService {
  static Dio dio = Dio();

  static Future<Note> getAll() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      Response response = await dio.get(
        "https://notesappapi.runasp.net/api/Notes",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return Note.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }

  static Future<void> addNote({
    required String title,
    required String description,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");
      await dio.post(
        "https://notesappapi.runasp.net/api/Notes",
        data: {"title": title, "description": description},

        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }

  static Future<void> deleteNote({required int id}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");
      await dio.delete(
        "https://notesappapi.runasp.net/api/Notes/$id",
        data: {"id": id},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }
}
