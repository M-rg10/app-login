import 'package:flutter/material.dart';

class Customtextform extends StatelessWidget {
  final String hinttext;
  final TextEditingController mycontrol;
  final String? Function(String?)? validator;
  const Customtextform({super.key,required this.hinttext,required this.mycontrol,required this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        keyboardType: TextInputType.emailAddress,
      validator:validator,
      controller: mycontrol,
      decoration: InputDecoration(
        
        hintText: hinttext,
        hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
        contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 125, 125, 125),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}
