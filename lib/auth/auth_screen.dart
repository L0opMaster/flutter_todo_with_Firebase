import 'package:flutter/material.dart';
import 'package:todo_list/auth/auth_form.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Authentication')),
      body: AuthForm(),
    );
  }
}
