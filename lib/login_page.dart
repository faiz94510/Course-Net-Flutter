
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController nameField = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextFormField(
            controller: nameField ,
            obscureText: false,
            onChanged: (value) {
              
              setState(() {
              
              });
            },
          ),
          Text(nameField.text)
        ],
      ),
    );
  }
}
