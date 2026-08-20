import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import '../constant/strings.dart';
import '../custom_function.dart';
import '../widgets/custom_email_form_field.dart';
import '../widgets/custom_logo.dart';
import '../widgets/custom_password_form_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String password = '';
  String confirmPassword = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
                SizedBox(height: 100),
                CustomLogo(),
                SizedBox(height: 20),
                Text(
                  "Get Started!",
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
                SizedBox(height: 20),
                CustomEmailFormField(
                  emailController: _emailController,
                ),
                SizedBox(height: 20),
                CustomPasswordField(
                  passwordController: _passwordController,
                  validator: (value) => passwordValidator(value),
                ),
                SizedBox(height: 20),
                CustomPasswordField(
                  passwordController: _confirmPasswordController,
                  labelText: "Confirm Password",
                  hintText: "Re-enter your password",
                  validator: (value) =>
                      confirmPasswordValidator(value, _passwordController.text),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      //todo: confirm email and password
                      await fireSignUp(context, _emailController.text,
                          _confirmPasswordController.text);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: Size(double.infinity, 50),
                  ),
                  child: Text("Sign Up",
                      style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                        child:
                            Divider(thickness: 1, color: Colors.grey.shade300)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text("OR"),
                    ),
                    Expanded(
                        child:
                            Divider(thickness: 1, color: Colors.grey.shade300)),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    MaterialButton(
                        onPressed: () async {
                          await signInWithGoogle();
                          if (FirebaseAuth.instance.currentUser != null) {
                            Navigator.pushNamedAndRemoveUntil(
                                context, homeScreen, (route) => false);
                          }
                        },
                        child: Image.asset("assets/images/GoogleLogo.png",
                            width: 50, height: 50)),
                    MaterialButton(
                        onPressed: () {},
                        child: Image.asset("assets/images/FacebookLogo.png",
                            width: 50, height: 50)),
                  ],
                ),
                SizedBox(height: 20),
                TextButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, signInScreen),
                  child: Text("Already have an account? Sign in",
                      style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
