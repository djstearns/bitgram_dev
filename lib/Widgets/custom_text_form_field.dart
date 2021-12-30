import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String hintText, labelText;
  final Function validator;
  final TextEditingController controller;
  final bool obscureText;
  const CustomTextFormField({
    Key key,
    this.hintText,
    this.labelText,
    this.validator,
    this.controller,
    this.obscureText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText == null ? false : obscureText,
      controller: controller,
      validator: validator,
      decoration: InputDecoration(hintText: hintText, labelText: labelText),
    );
  }
}
