import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:okazz/EndLogin.dart';
import 'package:okazz/FindingOfCar.dart';
import 'package:okazz/firebase_options.dart';
import 'package:okazz/loginScreen.dart';
import 'package:okazz/onbording.dart';
import 'package:okazz/profile.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Martina',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark()
          .copyWith(colorScheme: ColorScheme.fromSeed(seedColor: Colors.black)),
      home: OnboardingScreen(),
    );
  }
}
