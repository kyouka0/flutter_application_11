import 'package:flutter/material.dart';

import 'package:flutter_application_11/providers/auth_provider.dart';
import 'package:flutter_application_11/screens/home.dart';
import 'package:flutter_application_11/screens/signup_page.dart';
import 'package:flutter_application_11/widgets/auth_custom.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  LoginPage();

  @override
  Widget build(BuildContext context) {
    final TextEditingController email = TextEditingController();
    final TextEditingController password = TextEditingController();
    GlobalKey<FormState> globalKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(title: Text("LoginPage")),

      body: Center(
        child: Form(
          key: globalKey,
          child: Column(
            children: [
              AuthCustom(
                controllerr: email,
                title: "Email",
                icon_Data: Icons.email,
                Validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter your email";
                  }
                  return null;
                },
              ),
              AuthCustom(
                controllerr: password,
                title: "Password",
                icon_Data: Icons.password,
                Validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter your Password";
                  }
                  return null;
                },
              ),
              Consumer<AuthProvider>(
                builder: (context, provider, child) => ElevatedButton(
                  onPressed: () async {
                    if (globalKey.currentState!.validate()) {
                      await provider.Login(
                        email: email.text,
                        password: password.text,
                      );
                      bool x = await provider.acc?.status ?? false;
                      if (x == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Home(userid: provider.acc!.userId),
                          ),
                        );
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(provider.acc?.message ?? " ")),
                      );
                    }
                  },
                  child: Text("Login"),
                ),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignupPage()),
                  );
                },
                child: Text("SignUp"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
