import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'constant/strings.dart';
import 'firebase_options.dart';
import 'app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MedEaseApp(
      appRouter: AppRouter(),
    ),
  );
}

class MedEaseApp extends StatelessWidget {
  final AppRouter appRouter;
  const MedEaseApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: FirebaseAuth.instance.currentUser != null
          //! todo : && FirebaseAuth.instance.currentUser!.emailVerified
          ? homeScreen
          : medEaseWelcomeScreen,
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}



/*
!!! IMPORTANT !!!
!!! To get the SHA-1 key for the android app, run the following command in the terminal:
PS D:\programing\problems\firebasecli2> cd android
PS D:\programing\problems\firebasecli2\android>  ./gradlew signingReport

*/