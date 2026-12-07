import 'package:flutter/material.dart';
import 'package:flutter_application_3/providers/auth_provider.dart';
import 'package:flutter_application_3/screens/login_page.dart';
import 'package:flutter_application_3/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(
              "Sign Up",
              style: TextStyle(color: Colors.black, fontWeight: .bold),
            ),
            CustomTextField(
              controller: nameController,
              label: "Name",
              hint: "Mohamed Ahmed",
              prefixIcon: Icons.person,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Check your Name";
                }
                return null;
              },
            ),
            CustomTextField(
              controller: emailController,
              label: "Email",
              hint: "mohamed@gmail.com",
              prefixIcon: Icons.email,
              validator: (value) {
                if (value == null ||
                    value.isEmpty ||
                    !value.contains("@gmail.com")) {
                  return "Check your Email";
                }
                return null;
              },
            ),
            CustomTextField(
              controller: phoneController,
              label: "Phone",
              hint: "01122334455",
              prefixIcon: Icons.phone,
              validator: (value) {
                if (value == null ||
                    value.isEmpty ||
                    value.length > 11 ||
                    value.length < 11) {
                  return "Check your Phone";
                }
                return null;
              },
            ),
            CustomTextField(
              controller: passwordController,
              label: "Password",
              hint: "12345678",
              prefixIcon: Icons.lock,
              validator: (value) {
                if (value == null || value.isEmpty || value.length < 8) {
                  return "Check your Password";
                }
                return null;
              },
            ),

            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final bool success = await provider.signUpProvider(
                    name: nameController.text,
                    phone: phoneController.text,
                    email: emailController.text,
                    password: passwordController.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(provider.data?.message ?? "Try Again"),
                    ),
                  );

                  if (success) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  }
                } else {}
              },
              child: Text("Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}
