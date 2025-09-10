// ignore_for_file: avoid_single_cascade_in_expression_statements, unused_import, unnecessary_import, unused_local_variable, use_build_context_synchronously, avoid_print, unused_field, non_constant_identifier_names, file_names, body_might_complete_normally_nullable

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:trythings/compnents/textfeildform.dart';
import 'package:trythings/pages/Signup.dart';
import 'package:trythings/pages/home.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});
  static const String screenRoute = 'signup';

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  GlobalKey<FormState> Formstate = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  final _auth = FirebaseAuth.instance;
  // late String email;
  // late String password;
  bool showspinner = false;
  late final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: Formstate,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Customtextform(
                  hinttext: 'enter your email',
                  mycontrol: email,
                  validator: (val) {
                    if (val == "") {
                      return "cant yo be empty";
                    }
                  },
                ),
                Customtextform(
                  hinttext: 'enter your password',
                  mycontrol: password,
                  validator: (val) {
                    if (val == "") {
                      return "cant yo be empty";
                    }
                  },
                ),

                // TextFormField(

                //   keyboardType: TextInputType.emailAddress,
                //   textAlign: TextAlign.center,
                //   onChanged: (value) {
                //     email = value;
                //   },
                //                   decoration: InputDecoration(

                //     hintText: 'Enter your Email',

                //     contentPadding: EdgeInsets.symmetric(
                //       vertical: 10,
                //       horizontal: 20,
                //     ),
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.all(Radius.circular(10)),
                //     ),
                //     enabledBorder: OutlineInputBorder(
                //       borderSide: BorderSide(color: Colors.orange, width: 1),
                //       borderRadius: BorderRadius.all(Radius.circular(10)),
                //     ),
                //     focusedBorder: OutlineInputBorder(
                //       borderSide: BorderSide(color: Colors.blue, width: 2),
                //       borderRadius: BorderRadius.all(Radius.circular(10)),
                //     ),
                //   ),
                // ),
                SizedBox(height: 20),

                // TextFormField(
                //   obscureText: true,
                //   textAlign: TextAlign.center,
                //   onChanged: (value) {
                //     password = value;
                //   },
                //   decoration: InputDecoration(
                //     hintText: 'Enter your password',
                //     contentPadding: EdgeInsets.symmetric(
                //       vertical: 10,
                //       horizontal: 20,
                //     ),
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.all(Radius.circular(10)),
                //     ),
                //     enabledBorder: OutlineInputBorder(
                //       borderSide: BorderSide(color: Colors.orange, width: 1),
                //       borderRadius: BorderRadius.all(Radius.circular(10)),
                //     ),
                //     focusedBorder: OutlineInputBorder(
                //       borderSide: BorderSide(color: Colors.blue, width: 2),
                //       borderRadius: BorderRadius.all(Radius.circular(10)),
                //     ),
                //   ),
                // ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (Formstate.currentState!.validate()) {
                      try {
                        final credential = await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                              email: email.text,
                              password: password.text,
                            );
                        Navigator.pushReplacementNamed(
                          context,
                          Home.screenRoute,
                        );
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          print('The password provided is too weak.');
                          AwesomeDialog(
                            context: context,
                            dialogType: DialogType.info,
                            animType: AnimType.rightSlide,
                            title: 'Dialog Title',
                            desc: 'The password provided is too weak.',
                            btnCancelOnPress: () {},
                            btnOkOnPress: () {},
                          ).show();
                        } else if (e.code == 'email-already-in-use') {
                          print('The account already exists for that email.');
                          AwesomeDialog(
                            context: context,
                            dialogType: DialogType.info,
                            animType: AnimType.rightSlide,
                            title: 'Dialog Title',
                            desc: 'The account already exists for that email.',
                            btnCancelOnPress: () {},
                            btnOkOnPress: () {},
                          ).show();
                        }
                      } catch (e) {
                        print(e);
                      }
                    } else {
                      print("noooooooot vaild");
                    }
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      const Color.fromARGB(255, 18, 151, 246),
                    ),
                    padding: WidgetStateProperty.all(EdgeInsets.all(12)),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  child: Text(
                    "Sign up",
                    style: TextStyle(fontSize: 19, color: Colors.white),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
