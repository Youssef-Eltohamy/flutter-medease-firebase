import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constant/strings.dart';
import '../widgets/custom_background.dart';

class MedEaseWelcomeScreen extends StatelessWidget {
  const MedEaseWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackground(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            verticalDirection: VerticalDirection.up,
            children: [
              Row(
                children: [
                  Expanded(
                    child: MaterialButton(
                      height: 90,
                      onPressed: () =>
                          Navigator.pushNamed(context, signInScreen),
                      child: Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: MaterialButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, signUpScreen),
                      height: 90,
                      color: Colors.white,
                      textColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(50),
                        ),
                      ),
                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 160),
              Text(
                'Get the guidance you need,\nanytime, anywhere',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Welcome to MedEase',
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
