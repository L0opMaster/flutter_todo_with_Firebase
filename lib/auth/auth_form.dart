import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({super.key});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formKey = GlobalKey<FormState>();
  String? _authError;
  var _email = '';
  var _username = '';
  var _password = '';
  bool _isLogin = true;

  startAuthentication() async {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();
    if (isValid) {
      _formKey.currentState!.save();
      submitform(_email, _username, _password);
    }
  }

  submitform(String email, String username, String password) async {
    final auth = FirebaseAuth.instance;
    UserCredential authResult;

    try {
      if (_isLogin) {
        authResult = await auth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
      } else {
        authResult = await auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
      }
      // clear error on success
      setState(() {
        _authError = null;
      });
    } on FirebaseAuthException catch (e) {
      print('Error code ${e.code}');
      setState(() {
        _authError = _isLogin
            ? _loginErrorMessage(e.code)
            : _signupErrorMessage(e.code);
      });
    }
  }

  String _loginErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found with this email';
      case 'wrong-password':
        return 'Incorrect password';
      case 'invalid-email':
        return 'Invalid email address';
      case 'user-disabled':
        return 'This account has been disabled';
      default:
        return 'Login failed. Please try again';
    }
  }

  String _signupErrorMessage(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'The provided email is already in use by an existing user. Each user must have a unique email.';
      case 'invalid-email':
        return 'Invalid email address';
      default:
        return 'Sign up failed. Please try again';
    }
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return SizedBox(
      height: media.height,
      width: media.width,
      child: ListView(
        children: <Widget>[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20),
                  _buildEmailForm(),
                  if (!_isLogin) const SizedBox(height: 20),
                  if (!_isLogin) _buildUsernamForm(),

                  const SizedBox(height: 20),
                  _buildPasswordForm(),

                  // error message
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: _authError == null
                        ? const SizedBox.shrink()
                        : Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                SizedBox(
                                  width: media.width * 0.9,
                                  child: Text(
                                    _authError!,
                                    key: ValueKey(_authError),
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                ),
                                SizedBox(height: 10),
                              ],
                            ),
                          ),
                  ),
                  _buildTextFieldButtom(),
                  _buildSubmit(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Row _buildTextFieldButtom() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () {
            setState(() {
              _isLogin = !_isLogin;
            });
          },
          child: Text(
            _isLogin
                ? 'Create new account or sign up'
                : 'I already have account',
          ),
        ),
      ],
    );
  }

  ElevatedButton _buildSubmit() {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(0, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
      onPressed: () {
        startAuthentication();
      },
      label: Text(
        _isLogin ? 'Login' : 'Sign Up',
        style: GoogleFonts.robotoMono(color: Colors.white, fontSize: 14),
      ),
      icon: Icon(_isLogin ? Icons.login : Icons.create, color: Colors.white),
    );
  }

  TextFormField _buildEmailForm() {
    return TextFormField(
      validator: (String? text) {
        if (text!.isEmpty) {
          return 'Email is Required';
        }
        if (EmailValidator.validate(text) == false) {
          return 'Email format is correct';
        }
        return null;
      },
      onSaved: (text) {
        _email = text!;
      },
      key: ValueKey('email'),
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.email_outlined),
        labelText: 'Email',
        hintText: 'Enter your email',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  TextFormField _buildUsernamForm() {
    return TextFormField(
      validator: (String? text) {
        if (text!.isEmpty) {
          return 'Username is Required';
        }
        if (!RegExp(r'^[a-z]+$').hasMatch(text)) {
          return 'Username only containt lowercase';
        }
        return null;
      },
      onSaved: (text) {
        _username = text!;
      },
      key: ValueKey('username'),
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.person),
        labelText: 'Username',
        hintText: 'Enter your username',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildPasswordForm() {
    return TextFormField(
      obscureText: true,
      validator: (String? text) {
        if (text!.isEmpty) {
          return 'Password is Required';
        }
        if (text.length < 8) {
          return 'Password should has at least 8';
        }
        return null;
      },
      onSaved: (text) {
        _password = text!;
      },
      key: ValueKey('password'),
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.lock),
        labelText: 'Password',
        hintText: 'Enter your password',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
