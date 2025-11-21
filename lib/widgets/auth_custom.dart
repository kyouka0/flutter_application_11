import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AuthCustom extends StatelessWidget {
  final TextEditingController controllerr ;
  final String title ;
  final IconData icon_Data;
  final String? Function(String?) Validator;
  const AuthCustom({super.key, required this.controllerr, required this.title, required this.icon_Data, required this.Validator});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controllerr,
      decoration: InputDecoration(icon: Icon(icon_Data), label: Text(title)),
    );
  }
}
