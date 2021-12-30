import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:bitgram/Services/auth_services.dart';
import 'package:bitgram/Src/Home/home_screen.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart';

import 'package:firebase_core/firebase_core.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Firebase.initializeApp();
    init();
  }

  void init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await AuthServices.setCurrentUserToMap(user.uid);
      Helper.toReplacementScreen(context, HomeScreen());
    } else if (user == null) {
      Helper.toReplacementScreen(context, LoginScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
            child: Container(
          child: RichText(
            text: TextSpan(
                text: 'Bit',
                style: headingTextStyle.copyWith(
                  color: Colors.black,
                ),
                children: [
                  TextSpan(
                      text: 'Gram',
                      style: headingTextStyle.copyWith(color: primaryColor))
                ]),
          ),
        )),
      ),
    );
  }
}
