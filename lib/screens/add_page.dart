import 'package:flutter/material.dart';
import 'package:flutter_application_3/providers/notes_provider.dart';
import 'package:provider/provider.dart';

class AddPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    String title = "";
    String description = "";
    return Container(
      child: Column(
        mainAxisSize: .min,
        children: [
          Text("Add Note"),
          TextField(
            controller: TextEditingController(text: title),
            onChanged: (value) {
              title = value;
            },
          ),
          TextField(
            controller: TextEditingController(text: description),
            onChanged: (value) {
              description = value;
            },
          ),

          TextButton(
            onPressed: () {
              if (title.isNotEmpty && description.isNotEmpty) {
                context.read<NotesProvider>().addNoteProvider(
                  title: title,
                  description: description,
                );
              }
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }
}
