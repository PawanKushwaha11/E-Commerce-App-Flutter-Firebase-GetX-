import 'package:flutter/material.dart';

class LoginTextFild extends StatelessWidget {
  const LoginTextFild({
    Key? key,
    required this.hinttext,
    required this.Labeltext,
    required this.controllertext,
  }) : super(key: key);
  final String hinttext;
  final TextEditingController controllertext;
  final String Labeltext;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        child: TextFormField(
          controller: controllertext,
          decoration: InputDecoration(
              hintText: hinttext, labelText: Labeltext, border: OutlineInputBorder()),
        ),
      ),
    );
  }
}
