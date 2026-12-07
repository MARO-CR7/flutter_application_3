import 'package:flutter/foundation.dart';
import 'package:flutter_application_3/models/note_model.dart';
import 'package:flutter_application_3/models/profile_model.dart';
import 'package:flutter_application_3/services/note_service.dart';
import 'package:flutter_application_3/services/profile_service.dart';

class NotesProvider extends ChangeNotifier {
  Note? data;
  Profile? profile;

  Future<void> getAllProvider() async {
    data = await NoteService.getAll();
    notifyListeners();
  }

  Future<void> addNoteProvider({
    required String title,
    required String description,
  }) async {
    await NoteService.addNote(title: title, description: description);
    await getAllProvider();
  }

  Future<void> deleteNoteProvider({required int id}) async {
    await NoteService.deleteNote(id: id);
    await getAllProvider();
  }

  Future<void> getProfileProvider() async {
    profile = await ProfileService.getProfile();
    notifyListeners();
  }

  Future<void> updateProfileProvider({
    required String name,
    required String email,
    required String phone,
  }) async {
    profile = await ProfileService.updateProfile(
      name: name,
      email: email,
      phone: phone,
    );
    notifyListeners();
  }
}
