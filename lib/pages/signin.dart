// ignore_for_file: avoid_single_cascade_in_expression_statements, duplicate_ignore, body_might_complete_normally_nullable, dead_code, unnecessary_nullable_for_final_variable_declarations
// ignore_for_file: avoid_single_cascade_in_expression_statements, unused_import, unnecessary_import, unused_local_variable, use_build_context_synchronously, avoid_print, unused_field, non_constant_identifier_names, file_names

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trythings/compnents/textfeildform.dart';
import 'package:trythings/pages/Signup.dart';
import 'package:trythings/pages/home.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});
  static const String screenRoute = 'Signin';

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  bool islodding = false;
  GlobalKey<FormState> Formstate = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  late final String? Function(String?)? validator;
  final _auth = FirebaseAuth.instance;

  Future signInWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) {
      return;
    }
    // Obtain the auth details from the request
    final GoogleSignInAuthentication? googleAuth =
        await googleUser?.authentication;
    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    // Once signed in, return the UserCredential
    await FirebaseAuth.instance.signInWithCredential(credential);

    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(Home.screenRoute, (route) => false);
  }

  bool showspinner = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:islodding==true?Center(child: CircularProgressIndicator(),): Center(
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
                SizedBox(height: 20),

                Customtextform(
                  hinttext: 'enter your password',
                  mycontrol: password,
                  validator: (val) {
                    if (val == "") {
                      return "cant yo be empty";
                    }
                  },
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: () async {
                    if (email.text == '') {
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.info,
                        animType: AnimType.rightSlide,
                        title: 'Dialog Title',
                        desc: 'please fill email.',
                      ).show();
                      return;
                    }

                    try {
                      await FirebaseAuth.instance.sendPasswordResetEmail(
                        email: email.text,
                      );
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.success,
                        animType: AnimType.rightSlide,
                        title: 'Dialog Title',
                        desc: 'please go and check you inbox email.',
                      ).show();
                    } catch (e) {
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.info,
                        animType: AnimType.rightSlide,
                        title: 'Dialog Title',
                        desc: 'please make sure his is right email',
                      ).show();
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.only(top: 10, bottom: 20),
                    alignment: Alignment.topRight,
                    child: Text(
                      'forget password',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    // setState(() {
                    //   showspinner = true;
                    // });
                    if (Formstate.currentState!.validate()) {
                      try {
                        islodding = true;
                        setState(() {});
                        final credential = await FirebaseAuth.instance
                            .signInWithEmailAndPassword(
                              email: email.text,
                              password: password.text,
                            );
                        islodding = false;
                        setState(() {
                          
                        });
                        Navigator.pushReplacementNamed(
                          context,
                          Home.screenRoute,
                        );
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'invalid-credential') {
                          print('========No user found for that email.');
                          AwesomeDialog(
                            context: context,
                            dialogType: DialogType.info,
                            animType: AnimType.rightSlide,
                            title: 'Dialog Title',
                            desc: 'No user found for that email.',
                          ).show();
                        } else if (e.code == 'too-many-requests') {
                          print('Wrong password provided for that user.');
                          AwesomeDialog(
                            context: context,
                            dialogType: DialogType.info,
                            animType: AnimType.rightSlide,
                            title: 'Dialog Title',
                            desc: 'Wrong password provided for that user.',
                          ).show();
                        }
                      }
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
                    "Sign in",
                    style: TextStyle(fontSize: 19, color: Colors.white),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    signInWithGoogle();
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      const Color.fromARGB(255, 246, 71, 18),
                    ),
                    padding: WidgetStateProperty.all(EdgeInsets.all(12)),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  child: Text(
                    "Sign with google",
                    style: TextStyle(fontSize: 19, color: Colors.white),
                  ),
                ),
                SizedBox(height: 20),

                InkWell(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, Signup.screenRoute);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("if you font have an account"),
                      Text("sign up"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
