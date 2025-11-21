import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_11/providers/auth_provider.dart';
import 'package:flutter_application_11/screens/login_page.dart';
import 'package:flutter_application_11/widgets/auth_custom.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController email = TextEditingController();
    final TextEditingController name = TextEditingController();
    final TextEditingController phone = TextEditingController();
    final TextEditingController pass = TextEditingController();
    final GlobalKey<FormState> globalKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: Text("S")),
      body: Center(
        child: Form(
          key: globalKey,
          child: Column(
            children: [
              AuthCustom(
                controllerr: name,
                title: "Name",
                icon_Data: Icons.person,
                Validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter ur name";
                  }
                  return null;
                },
              ),
              AuthCustom(
                controllerr: email,
                title: "Email",
                icon_Data: Icons.email,
                Validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter ur email";
                  }
                  return null;
                },
              ),
              AuthCustom(
                controllerr: pass,
                title: "Password",
                icon_Data: Icons.password,
                Validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter ur pass";
                  }
                  return null;
                },
              ),
              AuthCustom(
                controllerr: phone,
                title: "Phone",
                icon_Data: Icons.contact_emergency,
                Validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter ur phone";
                  }
                  return null;
                },
              ),
              Consumer<AuthProvider>(
                builder: (context, provider, child) => ElevatedButton(
                  onPressed: () async {
                    if (globalKey.currentState!.validate()) {
                      bool x = await provider.acc?.status ?? false;
                      provider.SignUp(email: email.text, password: pass.text, contact: phone.text, name: name.text);
                      if (x == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                        );
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(provider.acc?.message ?? " ")),
                      );
                    }
                  },
                  child: Text("SignUp"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
