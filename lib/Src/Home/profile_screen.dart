import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:bitgram/Services/auth_services.dart';
import 'package:bitgram/Src/Home/home_screen.dart';
import 'package:bitgram/Src/login_screen.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:bitgram/Widgets/custom_button.dart';
import 'package:bitgram/Widgets/custom_text_form_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:firebase_messaging/firebase_messaging.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key key}) : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController;
  TextEditingController usernameController;
  var currentUserId;
  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    currentUserId = FirebaseAuth.instance.currentUser.uid;
    var userData = await AuthServices.getUserDetails(currentUserId);
    setState(() {
      emailController =
          TextEditingController(text: userData['email'].toString());
      usernameController =
          TextEditingController(text: userData['username'].toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Container(
          margin: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomTextFormField(
                validator: (val) =>
                    val.isEmpty ? "This field is required" : null,
                hintText: "Enter your username",
                labelText: "Username",
                controller: usernameController,
              ),
              CustomTextFormField(
                hintText: "Enter your email",
                labelText: "Email",
                controller: emailController,
                validator: (val) {
                  Pattern pattern =
                      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]"
                      r"{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]"
                      r"{0,253}[a-zA-Z0-9])?)*$";
                  RegExp regex = new RegExp(pattern);
                  if (!regex.hasMatch(val) || val == null)
                    return 'Enter a valid email address';
                  else
                    return null;
                },
              ),
              SizedBox(
                height: baseMargin - 10,
              ),
              SizedBox(
                height: baseMargin * 2,
              ),
              CustomButton(
                text: "Update",
                onTap: () async {
                  if (_formKey.currentState.validate()) {
                    var res = await AuthServices.updateUserDatainFirestore(
                        username: usernameController.text,
                        email: emailController.text,
                        uid: currentUserId);
                    if (res == "Success") {
                      Helper.showSnack(context, "Profile Updated Successfully");
                    } else {
                      Helper.showSnack(context, res.toString());
                    }
                  } else {
                    Helper.showSnack(context, "Fill the Fields Correctly");
                  }
                },
              ),
              SizedBox(
                height: baseMargin - 10,
              ),
              CustomButton(
                text: "Log out",
                onTap: () async {
                  bool res = await AuthServices.signOut();
                  if (res) {
                    Helper.toReplacementScreen(context, LoginScreen());
                  } else {
                    Helper.showSnack(context, "Something went wrong");
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
