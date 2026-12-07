import 'package:flutter/material.dart';
import 'package:flutter_application_3/providers/notes_provider.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotesProvider>();

    final nameController = TextEditingController(
      text: provider.profile?.data.name ?? "",
    );
    final emailController = TextEditingController(
      text: provider.profile?.data.email ?? "",
    );
    final phoneController = TextEditingController(
      text: provider.profile?.data.phone ?? "",
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.account_circle, size: 90, color: Colors.blue),
            const SizedBox(height: 20),
            TextField(
              controller: TextEditingController(
                text: provider.profile?.data.name,
              ),
              decoration: const InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: TextEditingController(
                text: provider.profile?.data.email,
              ),
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: TextEditingController(
                text: provider.profile?.data.phone,
              ),
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Phone",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: Consumer<NotesProvider>(
                builder: (context, value, child) {
                  if (value.profile == null) {
                    value.getProfileProvider();
                    return Center(child: CircularProgressIndicator());
                  }

                  return ElevatedButton(
                    onPressed: () async {
                      await context.read<NotesProvider>().updateProfileProvider(
                        name: nameController.text,
                        email: emailController.text,
                        phone: phoneController.text,
                      );
                      Navigator.pop(context);
                    },
                    child: const Text("Update"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
