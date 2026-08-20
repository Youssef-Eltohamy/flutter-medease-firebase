// ignore_for_file: use_build_context_synchronously

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'constant/strings.dart';

showSnackBar(context, text, onPressed, {timeInSec = 3}) {
  return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(text),
    action: SnackBarAction(
      label: "Ok",
      onPressed: onPressed,
    ),
    duration: Duration(seconds: timeInSec),
  ));
}

void customAwesomeDialog(
  BuildContext context, {
  String title = "Error",
  String desc = "Something went wrong",
  DialogType dialogType = DialogType.error,
  AnimType animType = AnimType.rightSlide,
  VoidCallback? btnOkOnPress,
  VoidCallback? btnCancelOnPress,
}) {
  AwesomeDialog(
    context: context,
    dialogType: dialogType,
    animType: animType,
    title: title,
    desc: desc,
    btnOkOnPress: btnOkOnPress ?? () => Navigator.pop(context),
    btnCancelOnPress: btnCancelOnPress,
  ).show();
}

//! todo: verify email
verifyEmail(context, email) {
  FirebaseAuth.instance.currentUser!.sendEmailVerification();
  showSnackBar(
    context,
    'A verification email has been sent to $email',
    () {},
  );
}

passwordValidator(value) {
  if (value == null || value.isEmpty) {
    return 'Please enter a password';
  } else if (value.length < 6) {
    return 'Password must be at least 6 characters';
  }
  return null;
}

confirmPasswordValidator(value, password) {
  if (value == null || value.isEmpty) {
    return 'Please Re-enter your password';
  } else if (value != password) {
    return 'Both passwords must be the same';
  }
  return null;
}

Future signInWithGoogle() async {
  // Trigger the authentication flow
  final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
  if (googleUser == null) {
    return;
  }

  // Obtain the auth details from the request
  final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

  // Create a new credential
  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth.accessToken,
    idToken: googleAuth.idToken,
  );

  // Once signed in, return the UserCredential
  return await FirebaseAuth.instance.signInWithCredential(credential);
}

fireLogin(context, emailAddress, password) async {
  customAwesomeDialog(
    context,
    dialogType: DialogType.info,
    title: "Loading",
    desc: "Signing in, please wait...",
    btnOkOnPress: () {},
  );
  try {
    await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: emailAddress, password: password);
    Navigator.pop(context);
    Navigator.pushNamedAndRemoveUntil(context, homeScreen, (route) => false);
  } on FirebaseAuthException catch (e) {
    Navigator.pop(context); // close the loading dialog

    String errorMessage;
    if (e.code == 'user-not-found') {
      errorMessage = "No user found with this email. Please sign up first.";
    } else if (e.code == 'wrong-password') {
      errorMessage =
          "Incorrect password. Please try again or reset your password.";
    } else if (e.code == 'invalid-email') {
      errorMessage =
          "Invalid email format. Please enter a valid email address.";
    } else if (e.code == 'user-disabled') {
      errorMessage =
          "This account has been disabled. Contact support for help.";
    } else if (e.code == 'too-many-requests') {
      errorMessage = "Too many failed attempts. Try again later.";
    } else {
      errorMessage = "Login failed. Please check your email and password.";
    }

    customAwesomeDialog(
      context,
      title: "Error",
      desc: errorMessage,
      btnOkOnPress: () {},
    );
  } catch (e) {
    Navigator.pop(context); // close the loading dialog

    customAwesomeDialog(
      context,
      title: "Unexpected Error",
      desc: "Something went wrong. Please check your connection and try again.",
      btnOkOnPress: () {},
    );
  }
}

fireSignUp(BuildContext context, String email, String password) async {
  customAwesomeDialog(
    context,
    dialogType: DialogType.info,
    title: "Loading",
    desc: "Creating your account, please wait...",
    btnOkOnPress: () {},
  );

  try {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    Navigator.pop(context);
    Navigator.pushNamedAndRemoveUntil(context, homeScreen, (route) => false);
  } on FirebaseAuthException catch (e) {
    // Close loading dialog
    Navigator.pop(context);

    if (e.code == 'weak-password') {
      customAwesomeDialog(
        context,
        title: "Weak Password",
        desc:
            "The password provided is too weak. Try using a stronger password.",
        btnOkOnPress: () {},
      );
    } else if (e.code == 'email-already-in-use') {
      customAwesomeDialog(
        context,
        title: "Email Already in Use",
        desc:
            "The account already exists for that email. Try logging in instead.",
        btnOkOnPress: () {
          Navigator.pushReplacementNamed(context, signInScreen);
        },
      );
    } else {
      customAwesomeDialog(
        context,
        title: "Error",
        desc: e.message ?? "An unexpected error occurred. Please try again.",
        btnOkOnPress: () {},
      );
    }
  } catch (e) {
    Navigator.pop(context);
    customAwesomeDialog(
      context,
      title: "Something Went Wrong",
      desc: "Please check your internet connection and try again.",
      btnOkOnPress: () {},
    );
  }
}



/* 
** Firestore CRUD Operations
*A simple example of adding a user to a Firestore collection
 CollectionReference users = FirebaseFirestore.instance.collection('users');

    Future<void> addUser() {
      return users
          .add({
            'full_name': fullName, // John Doe
            'company': company, // Stokes and Sons
            'age': age // 42
          })
          .then((value) => print("User Added"))
          .catchError((error) => print("Failed to add user: $error"));
    }
*/