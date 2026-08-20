// import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
// import 'package:google_sign_in/google_sign_in.dart';

import '../constant/strings.dart';
import '../custom_function.dart';

import '../widgets/custom_email_form_field.dart';
import '../widgets/custom_logo.dart';
import '../widgets/custom_password_form_field.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
                  "Welcome back!",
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
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      //todo: Handle Forgot Password action
                      Navigator.pushNamed(context, forgotPasswordScreen);
                    },
                    child: Text("Forgot Password?",
                        style: TextStyle(color: Colors.blue)),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      await fireLogin(context, _emailController.text,
                          _passwordController.text);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: Size(double.infinity, 50),
                  ),
                  child: Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                SizedBox(height: 30),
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
                        // onPressed: () => customAwesomeDialog(context),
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
                      Navigator.pushReplacementNamed(context, signUpScreen),
                  child: Text("Don't have an account? Sign up",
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
