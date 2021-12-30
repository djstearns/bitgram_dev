import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    Key key,
    this.onTap,
    this.text,
    this.color,
  }) : super(key: key);

  final Function onTap;
  final String text;
  final color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(color: color == null ? primaryColor : color, borderRadius: BorderRadius.circular(20)),
        child: Center(
          child: Text(
            text,
            style: highTextStyle,
          ),
        ),
      ),
    );
  }
}
