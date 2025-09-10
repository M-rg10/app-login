// ignore_for_file: avoid_print

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:trythings/pages/Signup.dart';
import 'package:trythings/pages/addcategory.dart';
import 'package:trythings/pages/home.dart';
import 'package:trythings/pages/signin.dart';
import 'package:trythings/pages/welcome.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  void initState() {
  FirebaseAuth.instance
  .authStateChanges()
  .listen((User? user) {
    if (user == null) {
      print('=======User is currently signed out!');
    } else {
      print('=======User is signed in!');
    }
  });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
        initialRoute:FirebaseAuth.instance.currentUser==null? Welcome.screenRoute:Home.screenRoute ,
        routes: {
          Welcome.screenRoute: (context) => Welcome(),
          
          Signin.screenRoute: (context) => Signin(),
          Signup.screenRoute: (context) => Signup(),
          Home.screenRoute: (context) => Home(),
          Addcategory.screenRoute: (context) => Addcategory(),
        }
    );
  }
}
