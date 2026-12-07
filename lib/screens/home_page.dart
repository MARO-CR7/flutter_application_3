import 'package:flutter/material.dart';
import 'package:flutter_application_3/providers/notes_provider.dart';
import 'package:flutter_application_3/screens/add_page.dart';
import 'package:flutter_application_3/screens/profile_page.dart';
import 'package:flutter_application_3/widgets/custom_home_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Consumer<NotesProvider>(
            builder: (context, provider, child) {
              if (provider.data == null) {
                provider.getAllProvider();
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              }

              final notesList = provider.data?.data ?? [];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Note App',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.account_circle,
                          color: Colors.white,
                          size: 36,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ProfilePage(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Consumer<NotesProvider>(
                        builder: (context, value, child) {
                          final notes = value.data?.data;
                          if (notes == null) {
                            value.getAllProvider();
                            return Center(child: CircularProgressIndicator());
                          }

                          return ListView.builder(
                            itemCount: notesList.length,
                            itemBuilder: (context, index) {
                              final note = notesList[index];
                              return CustomListTile(
                                title: note.title,
                                description: note.description,
                                date: note.date,
                                onDelete: () {
                                  provider.deleteNoteProvider(id: note.id);
                                },
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const AddPage(),
          );
        },
      ),
    );
  }
}
