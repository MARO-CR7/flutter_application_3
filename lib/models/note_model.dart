class NoteModel {
  final int id;
  final String title;
  final String description;
  final String date;

  NoteModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
  });
}

class Note {
  final String message;
  final List<NoteModel> data;

  new({required this.message, required this.data});

  factory Note.fromJson(Map<String, dynamic> json) {
    final tempList = json["notes"].map<NoteModel>(
      (item) => NoteModel(
        id: item["id"],
        title: item["title"],
        description: item["description"],
        date: item["date"],
      ),
    );
    return Note(message: json["message"], data: tempList);
  }
}
