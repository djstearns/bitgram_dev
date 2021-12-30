import 'dart:developer';
import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:flutter/material.dart';

class Helper {
  static setHeight(BuildContext context, {height: 1}) {
    return MediaQuery.of(context).size.height * height;
  }

  static setWidth(BuildContext context, {width: 1}) {
    return MediaQuery.of(context).size.width * width;
  }

  static toScreen(context, screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  static toReplacementScreen(context, screen) {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => screen));
  }

  static showSnack(context, message, {color: primaryColor, duration: 4}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          message,
          style: normalTextStyle.copyWith(fontSize: 14),
        ),
        backgroundColor: color,
        duration: Duration(seconds: duration)));
  }

  static showLog(message) {
    log("APP SAYS: $message");
  }

  static showCircularProgress(context) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => Center(
        child: SizedBox(
          height: 35,
          width: 35,
          child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(buttonColor)),
        ),
      ),
    );
  }
}
